class Mensaje < ApplicationRecord
  belongs_to :conversacion, touch: true
  belongs_to :emisor, class_name: "Persona", foreign_key: "emisor_id"

  validates :contenido, presence: true

  after_create_commit :broadcast_to_participants

  private

  def broadcast_to_participants
    participantes = [ conversacion.comprador, conversacion.vendedor ].compact
    participantes.each do |persona|
      broadcast_append_to(
        [ conversacion, "mensajes", persona.id ],
        target: "conversacion_#{conversacion.id}_mensajes",
        partial: "mensajes/mensaje",
        locals: { mensaje: self, viewer_id: persona.id }
      )
    end
  end
end
