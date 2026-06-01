class MergeComprasAndCarritosIntoCarritoCompra < ActiveRecord::Migration[8.1]
  def up
    create_table :carrito_compra do |t|
      t.references :persona, null: false, foreign_key: { on_delete: :cascade }
      t.string :tipo, null: false, default: "carrito"
      t.string :estado, null: false, default: "activo"
      t.integer :total, null: false, default: 0
      t.datetime :fecha
      t.string :metodo_entrega, null: false, default: "retiro"
      t.string :direccion
      t.integer :costo_envio, null: false, default: 0
      t.string :numero_orden
      t.bigint :compra_legacy_id
      t.bigint :carrito_legacy_id

      t.timestamps
    end

    add_index :carrito_compra, :tipo
    add_index :carrito_compra, :estado
    add_index :carrito_compra,
              :numero_orden,
              unique: true,
              where: "numero_orden IS NOT NULL",
              name: "index_carrito_compra_on_numero_orden"
    add_index :carrito_compra,
              :compra_legacy_id,
              unique: true,
              where: "compra_legacy_id IS NOT NULL",
              name: "index_carrito_compra_on_compra_legacy_id"
    add_index :carrito_compra,
              :carrito_legacy_id,
              unique: true,
              where: "carrito_legacy_id IS NOT NULL",
              name: "index_carrito_compra_on_carrito_legacy_id"
    add_index :carrito_compra,
              :persona_id,
              unique: true,
              where: "tipo = 'carrito' AND estado = 'activo'",
              name: "index_carrito_compra_on_persona_activo"

    create_table :carrito_compra_items do |t|
      t.references :carrito_compra,
                   null: false,
                   foreign_key: { to_table: :carrito_compra, on_delete: :cascade }
      t.references :producto, null: false, foreign_key: true
      t.integer :cantidad, null: false, default: 1
      t.integer :precio_unitario

      t.timestamps
    end

    add_index :carrito_compra_items, [ :carrito_compra_id, :producto_id ], unique: true

    add_reference :conversaciones,
            :carrito_compra,
            foreign_key: { to_table: :carrito_compra }
    add_reference :resenas_vendedor,
            :carrito_compra,
            foreign_key: { to_table: :carrito_compra }

    add_column :personas, :direccion, :string
    add_column :compras, :direccion, :string

    return unless table_exists?(:direcciones)

    execute <<~SQL
      UPDATE personas p
      SET direccion = source.direccion
      FROM (
        SELECT DISTINCT ON (persona_id)
          persona_id,
          CONCAT_WS(', ',
            NULLIF(TRIM(calle || ' ' || numero), ''),
            NULLIF(comuna, ''),
            NULLIF(ciudad, ''),
            NULLIF(region, ''),
            NULLIF(codigo_postal, '')
          ) AS direccion
        FROM direcciones
        ORDER BY persona_id, created_at DESC
      ) source
      WHERE p.id = source.persona_id
        AND (p.direccion IS NULL OR p.direccion = '');
    SQL

    execute <<~SQL
      UPDATE compras c
      SET direccion = CONCAT_WS(', ',
        NULLIF(TRIM(d.calle || ' ' || d.numero), ''),
        NULLIF(d.comuna, ''),
        NULLIF(d.ciudad, ''),
        NULLIF(d.region, ''),
        NULLIF(d.codigo_postal, '')
      )
      FROM direcciones d
      WHERE c.direccion_id = d.id
        AND (c.direccion IS NULL OR c.direccion = '');
    SQL

    execute <<~SQL
      INSERT INTO carrito_compra (
        persona_id,
        tipo,
        estado,
        total,
        fecha,
        metodo_entrega,
        direccion,
        costo_envio,
        numero_orden,
        compra_legacy_id,
        created_at,
        updated_at
      )
      SELECT
        c.cliente_id,
        'compra',
        c.estado,
        c.total,
        c.fecha,
        c.metodo_entrega,
        c.direccion,
        c.costo_envio,
        c.numero_orden,
        c.id,
        c.created_at,
        c.updated_at
      FROM compras c;
    SQL

    execute <<~SQL
      UPDATE conversaciones conv
      SET carrito_compra_id = cc.id
      FROM carrito_compra cc
      WHERE cc.compra_legacy_id = conv.compra_id;
    SQL

    execute <<~SQL
      UPDATE resenas_vendedor rv
      SET carrito_compra_id = cc.id
      FROM carrito_compra cc
      WHERE cc.compra_legacy_id = rv.compra_id;
    SQL

    execute <<~SQL
      INSERT INTO carrito_compra_items (
        carrito_compra_id,
        producto_id,
        cantidad,
        precio_unitario,
        created_at,
        updated_at
      )
      SELECT
        cc.id,
        dc.producto_id,
        dc.cantidad,
        dc.precio_unitario,
        dc.created_at,
        dc.updated_at
      FROM detalle_compras dc
      JOIN carrito_compra cc ON cc.compra_legacy_id = dc.compra_id;
    SQL

    execute <<~SQL
      INSERT INTO carrito_compra (
        persona_id,
        tipo,
        estado,
        total,
        fecha,
        metodo_entrega,
        direccion,
        costo_envio,
        carrito_legacy_id,
        created_at,
        updated_at
      )
      SELECT
        ca.persona_id,
        'carrito',
        ca.estado,
        0,
        NULL,
        'retiro',
        p.direccion,
        0,
        ca.id,
        ca.created_at,
        ca.updated_at
      FROM carritos ca
      LEFT JOIN personas p ON p.id = ca.persona_id;
    SQL

    execute <<~SQL
      INSERT INTO carrito_compra_items (
        carrito_compra_id,
        producto_id,
        cantidad,
        precio_unitario,
        created_at,
        updated_at
      )
      SELECT
        cc.id,
        ci.producto_id,
        ci.cantidad,
        ci.precio_snapshot,
        ci.created_at,
        ci.updated_at
      FROM carrito_items ci
      JOIN carrito_compra cc ON cc.carrito_legacy_id = ci.carrito_id
      ON CONFLICT (carrito_compra_id, producto_id)
      DO UPDATE
      SET cantidad = EXCLUDED.cantidad,
          precio_unitario = EXCLUDED.precio_unitario,
          updated_at = EXCLUDED.updated_at;
    SQL

    drop_table :carrito_items
    drop_table :carritos

    remove_reference :compras, :direccion, foreign_key: { to_table: :direcciones }
    drop_table :direcciones
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "La fusion de compras/carritos y eliminacion de direcciones no se puede revertir automaticamente"
  end
end
