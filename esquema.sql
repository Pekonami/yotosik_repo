--
-- PostgreSQL database dump
--

\restrict Yn5CmeV6P5Dk2RbsZh5HNEyMT2ToOiPLavkPkNzlyuDacoBzwMCsp1N4oBqMZmT

-- Dumped from database version 14.22 (Homebrew)
-- Dumped by pg_dump version 14.22 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: carrito_compra; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.carrito_compra (
    id bigint NOT NULL,
    persona_id bigint NOT NULL,
    tipo character varying DEFAULT 'carrito'::character varying NOT NULL,
    estado character varying DEFAULT 'activo'::character varying NOT NULL,
    total integer DEFAULT 0 NOT NULL,
    fecha timestamp(6) without time zone,
    metodo_entrega character varying DEFAULT 'retiro'::character varying NOT NULL,
    direccion character varying,
    costo_envio integer DEFAULT 0 NOT NULL,
    numero_orden character varying,
    carrito_legacy_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: carrito_compra_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.carrito_compra_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: carrito_compra_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.carrito_compra_id_seq OWNED BY public.carrito_compra.id;


--
-- Name: carrito_compra_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.carrito_compra_items (
    id bigint NOT NULL,
    carrito_compra_id bigint NOT NULL,
    producto_id bigint NOT NULL,
    cantidad integer DEFAULT 1 NOT NULL,
    precio_unitario integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: carrito_compra_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.carrito_compra_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: carrito_compra_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.carrito_compra_items_id_seq OWNED BY public.carrito_compra_items.id;


--
-- Name: configuracion_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.configuracion_items (
    id bigint NOT NULL,
    configuracion_pc_id bigint NOT NULL,
    producto_id bigint NOT NULL,
    cantidad integer DEFAULT 1 NOT NULL,
    rol_componente character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: configuracion_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.configuracion_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: configuracion_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.configuracion_items_id_seq OWNED BY public.configuracion_items.id;


--
-- Name: configuraciones_pc; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.configuraciones_pc (
    id bigint NOT NULL,
    persona_id bigint NOT NULL,
    nombre character varying NOT NULL,
    descripcion text,
    estado character varying DEFAULT 'borrador'::character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: configuraciones_pc_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.configuraciones_pc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: configuraciones_pc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.configuraciones_pc_id_seq OWNED BY public.configuraciones_pc.id;


--
-- Name: conversaciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.conversaciones (
    id bigint NOT NULL,
    comprador_id bigint NOT NULL,
    vendedor_id bigint NOT NULL,
    producto_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    carrito_compra_id bigint
);


--
-- Name: conversaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.conversaciones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: conversaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.conversaciones_id_seq OWNED BY public.conversaciones.id;


--
-- Name: detalle_compras; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.detalle_compras (
    id bigint NOT NULL,
    cantidad integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    precio_unitario integer NOT NULL,
    producto_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    carrito_compra_id bigint
);


--
-- Name: detalle_compras_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.detalle_compras_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: detalle_compras_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.detalle_compras_id_seq OWNED BY public.detalle_compras.id;


--
-- Name: importaciones_steam; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.importaciones_steam (
    id bigint NOT NULL,
    juego_id bigint NOT NULL,
    url character varying NOT NULL,
    estado character varying DEFAULT 'pendiente'::character varying NOT NULL,
    raw_payload text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: importaciones_steam_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.importaciones_steam_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: importaciones_steam_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.importaciones_steam_id_seq OWNED BY public.importaciones_steam.id;


--
-- Name: juegos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.juegos (
    id bigint NOT NULL,
    nombre character varying NOT NULL,
    steam_app_id integer,
    genero character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: juegos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.juegos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: juegos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.juegos_id_seq OWNED BY public.juegos.id;


--
-- Name: mensajes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mensajes (
    id bigint NOT NULL,
    conversacion_id bigint NOT NULL,
    emisor_id bigint NOT NULL,
    contenido text NOT NULL,
    leido boolean DEFAULT false NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: mensajes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.mensajes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mensajes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.mensajes_id_seq OWNED BY public.mensajes.id;


--
-- Name: notificaciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notificaciones (
    id bigint NOT NULL,
    persona_id bigint NOT NULL,
    tipo character varying NOT NULL,
    data jsonb DEFAULT '{}'::jsonb NOT NULL,
    leida boolean DEFAULT false NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: notificaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.notificaciones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notificaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.notificaciones_id_seq OWNED BY public.notificaciones.id;


--
-- Name: persona_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.persona_roles (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    persona_id bigint NOT NULL,
    role_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: persona_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.persona_roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: persona_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.persona_roles_id_seq OWNED BY public.persona_roles.id;


--
-- Name: personas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.personas (
    id bigint NOT NULL,
    apellidos character varying NOT NULL,
    correo_electronico character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    nombres character varying NOT NULL,
    numero_telefonico character varying,
    password_digest character varying,
    updated_at timestamp(6) without time zone NOT NULL,
    username character varying NOT NULL,
    estado_vendedor character varying DEFAULT 'no_vendedor'::character varying NOT NULL,
    direccion character varying,
    rut character varying,
    email character varying DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    reset_password_token character varying,
    reset_password_sent_at timestamp(6) without time zone,
    remember_created_at timestamp(6) without time zone,
    biografia text,
    ciudad character varying,
    sitio_web character varying
);


--
-- Name: personas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.personas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: personas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.personas_id_seq OWNED BY public.personas.id;


--
-- Name: productos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.productos (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    nombre character varying NOT NULL,
    precio integer NOT NULL,
    rank integer DEFAULT 0,
    stock integer DEFAULT 0,
    updated_at timestamp(6) without time zone NOT NULL,
    vendedor_id bigint NOT NULL,
    descripcion text,
    estado_publicacion character varying DEFAULT 'activo'::character varying NOT NULL,
    condicion character varying DEFAULT 'nuevo'::character varying NOT NULL,
    publicado_at timestamp(6) without time zone,
    categoria character varying NOT NULL,
    marca character varying NOT NULL
);


--
-- Name: productos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.productos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: productos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.productos_id_seq OWNED BY public.productos.id;


--
-- Name: reclamos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reclamos (
    id bigint NOT NULL,
    titulo character varying NOT NULL,
    descripcion text NOT NULL,
    tipo character varying NOT NULL,
    categoria character varying NOT NULL,
    estado character varying DEFAULT 'pendiente'::character varying NOT NULL,
    prioridad character varying DEFAULT 'media'::character varying NOT NULL,
    reclamante_id bigint NOT NULL,
    vendedor_id bigint,
    producto_id bigint,
    detalle_compra_id bigint,
    administrador_id bigint,
    resultado_investigacion text,
    resolucion character varying,
    notas_internas text,
    evidencias_urls character varying[] DEFAULT '{}'::character varying[] NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: reclamos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.reclamos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reclamos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.reclamos_id_seq OWNED BY public.reclamos.id;


--
-- Name: recomendacion_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recomendacion_items (
    id bigint NOT NULL,
    recomendacion_id bigint NOT NULL,
    producto_id bigint NOT NULL,
    razon text,
    tipo character varying DEFAULT 'base'::character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: recomendacion_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.recomendacion_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: recomendacion_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.recomendacion_items_id_seq OWNED BY public.recomendacion_items.id;


--
-- Name: recomendaciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recomendaciones (
    id bigint NOT NULL,
    persona_id bigint,
    juego_id bigint NOT NULL,
    preset character varying NOT NULL,
    resolucion character varying NOT NULL,
    fps_objetivo integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: recomendaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.recomendaciones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: recomendaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.recomendaciones_id_seq OWNED BY public.recomendaciones.id;


--
-- Name: requisitos_juegos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.requisitos_juegos (
    id bigint NOT NULL,
    juego_id bigint NOT NULL,
    preset character varying NOT NULL,
    resolucion character varying NOT NULL,
    fps_objetivo integer NOT NULL,
    cpu_referencia character varying,
    gpu_referencia character varying,
    ram_gb integer,
    storage_gb integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: requisitos_juegos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.requisitos_juegos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: requisitos_juegos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.requisitos_juegos_id_seq OWNED BY public.requisitos_juegos.id;


--
-- Name: resenas_plataforma; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resenas_plataforma (
    id bigint NOT NULL,
    persona_id bigint NOT NULL,
    calificacion integer NOT NULL,
    comentario text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: resenas_plataforma_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resenas_plataforma_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resenas_plataforma_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resenas_plataforma_id_seq OWNED BY public.resenas_plataforma.id;


--
-- Name: resenas_producto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resenas_producto (
    id bigint NOT NULL,
    producto_id bigint NOT NULL,
    comprador_id bigint NOT NULL,
    calificacion integer DEFAULT 5 NOT NULL,
    titulo character varying,
    comentario text,
    aprobada boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: resenas_producto_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resenas_producto_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resenas_producto_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resenas_producto_id_seq OWNED BY public.resenas_producto.id;


--
-- Name: resenas_vendedor; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resenas_vendedor (
    id bigint NOT NULL,
    vendedor_id bigint NOT NULL,
    comprador_id bigint NOT NULL,
    calificacion integer NOT NULL,
    comentario text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    carrito_compra_id bigint,
    conversacion_id bigint,
    titulo character varying
);


--
-- Name: resenas_vendedor_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resenas_vendedor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resenas_vendedor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resenas_vendedor_id_seq OWNED BY public.resenas_vendedor.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    nombre_rol character varying NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: carrito_compra id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra ALTER COLUMN id SET DEFAULT nextval('public.carrito_compra_id_seq'::regclass);


--
-- Name: carrito_compra_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra_items ALTER COLUMN id SET DEFAULT nextval('public.carrito_compra_items_id_seq'::regclass);


--
-- Name: configuracion_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion_items ALTER COLUMN id SET DEFAULT nextval('public.configuracion_items_id_seq'::regclass);


--
-- Name: configuraciones_pc id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuraciones_pc ALTER COLUMN id SET DEFAULT nextval('public.configuraciones_pc_id_seq'::regclass);


--
-- Name: conversaciones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversaciones ALTER COLUMN id SET DEFAULT nextval('public.conversaciones_id_seq'::regclass);


--
-- Name: detalle_compras id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_compras ALTER COLUMN id SET DEFAULT nextval('public.detalle_compras_id_seq'::regclass);


--
-- Name: importaciones_steam id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.importaciones_steam ALTER COLUMN id SET DEFAULT nextval('public.importaciones_steam_id_seq'::regclass);


--
-- Name: juegos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.juegos ALTER COLUMN id SET DEFAULT nextval('public.juegos_id_seq'::regclass);


--
-- Name: mensajes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mensajes ALTER COLUMN id SET DEFAULT nextval('public.mensajes_id_seq'::regclass);


--
-- Name: notificaciones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones ALTER COLUMN id SET DEFAULT nextval('public.notificaciones_id_seq'::regclass);


--
-- Name: persona_roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persona_roles ALTER COLUMN id SET DEFAULT nextval('public.persona_roles_id_seq'::regclass);


--
-- Name: personas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personas ALTER COLUMN id SET DEFAULT nextval('public.personas_id_seq'::regclass);


--
-- Name: productos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.productos ALTER COLUMN id SET DEFAULT nextval('public.productos_id_seq'::regclass);


--
-- Name: reclamos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos ALTER COLUMN id SET DEFAULT nextval('public.reclamos_id_seq'::regclass);


--
-- Name: recomendacion_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendacion_items ALTER COLUMN id SET DEFAULT nextval('public.recomendacion_items_id_seq'::regclass);


--
-- Name: recomendaciones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendaciones ALTER COLUMN id SET DEFAULT nextval('public.recomendaciones_id_seq'::regclass);


--
-- Name: requisitos_juegos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.requisitos_juegos ALTER COLUMN id SET DEFAULT nextval('public.requisitos_juegos_id_seq'::regclass);


--
-- Name: resenas_plataforma id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_plataforma ALTER COLUMN id SET DEFAULT nextval('public.resenas_plataforma_id_seq'::regclass);


--
-- Name: resenas_producto id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_producto ALTER COLUMN id SET DEFAULT nextval('public.resenas_producto_id_seq'::regclass);


--
-- Name: resenas_vendedor id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_vendedor ALTER COLUMN id SET DEFAULT nextval('public.resenas_vendedor_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: carrito_compra_items carrito_compra_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra_items
    ADD CONSTRAINT carrito_compra_items_pkey PRIMARY KEY (id);


--
-- Name: carrito_compra carrito_compra_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra
    ADD CONSTRAINT carrito_compra_pkey PRIMARY KEY (id);


--
-- Name: configuracion_items configuracion_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion_items
    ADD CONSTRAINT configuracion_items_pkey PRIMARY KEY (id);


--
-- Name: configuraciones_pc configuraciones_pc_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuraciones_pc
    ADD CONSTRAINT configuraciones_pc_pkey PRIMARY KEY (id);


--
-- Name: conversaciones conversaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversaciones
    ADD CONSTRAINT conversaciones_pkey PRIMARY KEY (id);


--
-- Name: detalle_compras detalle_compras_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_compras
    ADD CONSTRAINT detalle_compras_pkey PRIMARY KEY (id);


--
-- Name: importaciones_steam importaciones_steam_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.importaciones_steam
    ADD CONSTRAINT importaciones_steam_pkey PRIMARY KEY (id);


--
-- Name: juegos juegos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.juegos
    ADD CONSTRAINT juegos_pkey PRIMARY KEY (id);


--
-- Name: mensajes mensajes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mensajes
    ADD CONSTRAINT mensajes_pkey PRIMARY KEY (id);


--
-- Name: notificaciones notificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones
    ADD CONSTRAINT notificaciones_pkey PRIMARY KEY (id);


--
-- Name: persona_roles persona_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persona_roles
    ADD CONSTRAINT persona_roles_pkey PRIMARY KEY (id);


--
-- Name: personas personas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personas
    ADD CONSTRAINT personas_pkey PRIMARY KEY (id);


--
-- Name: productos productos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.productos
    ADD CONSTRAINT productos_pkey PRIMARY KEY (id);


--
-- Name: reclamos reclamos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos
    ADD CONSTRAINT reclamos_pkey PRIMARY KEY (id);


--
-- Name: recomendacion_items recomendacion_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendacion_items
    ADD CONSTRAINT recomendacion_items_pkey PRIMARY KEY (id);


--
-- Name: recomendaciones recomendaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendaciones
    ADD CONSTRAINT recomendaciones_pkey PRIMARY KEY (id);


--
-- Name: requisitos_juegos requisitos_juegos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.requisitos_juegos
    ADD CONSTRAINT requisitos_juegos_pkey PRIMARY KEY (id);


--
-- Name: resenas_plataforma resenas_plataforma_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_plataforma
    ADD CONSTRAINT resenas_plataforma_pkey PRIMARY KEY (id);


--
-- Name: resenas_producto resenas_producto_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_producto
    ADD CONSTRAINT resenas_producto_pkey PRIMARY KEY (id);


--
-- Name: resenas_vendedor resenas_vendedor_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_vendedor
    ADD CONSTRAINT resenas_vendedor_pkey PRIMARY KEY (id);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: idx_on_carrito_compra_id_producto_id_1f02e8761e; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_on_carrito_compra_id_producto_id_1f02e8761e ON public.carrito_compra_items USING btree (carrito_compra_id, producto_id);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_carrito_compra_items_on_carrito_compra_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_carrito_compra_items_on_carrito_compra_id ON public.carrito_compra_items USING btree (carrito_compra_id);


--
-- Name: index_carrito_compra_items_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_carrito_compra_items_on_producto_id ON public.carrito_compra_items USING btree (producto_id);


--
-- Name: index_carrito_compra_on_carrito_legacy_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_carrito_compra_on_carrito_legacy_id ON public.carrito_compra USING btree (carrito_legacy_id) WHERE (carrito_legacy_id IS NOT NULL);


--
-- Name: index_carrito_compra_on_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_carrito_compra_on_estado ON public.carrito_compra USING btree (estado);


--
-- Name: index_carrito_compra_on_numero_orden; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_carrito_compra_on_numero_orden ON public.carrito_compra USING btree (numero_orden) WHERE (numero_orden IS NOT NULL);


--
-- Name: index_carrito_compra_on_persona_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_carrito_compra_on_persona_activo ON public.carrito_compra USING btree (persona_id) WHERE (((tipo)::text = 'carrito'::text) AND ((estado)::text = 'activo'::text));


--
-- Name: index_carrito_compra_on_persona_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_carrito_compra_on_persona_id ON public.carrito_compra USING btree (persona_id);


--
-- Name: index_carrito_compra_on_tipo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_carrito_compra_on_tipo ON public.carrito_compra USING btree (tipo);


--
-- Name: index_config_items_on_config_pc_producto_rol; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_config_items_on_config_pc_producto_rol ON public.configuracion_items USING btree (configuracion_pc_id, producto_id, rol_componente);


--
-- Name: index_configuracion_items_on_configuracion_pc_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_configuracion_items_on_configuracion_pc_id ON public.configuracion_items USING btree (configuracion_pc_id);


--
-- Name: index_configuracion_items_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_configuracion_items_on_producto_id ON public.configuracion_items USING btree (producto_id);


--
-- Name: index_configuraciones_pc_on_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_configuraciones_pc_on_estado ON public.configuraciones_pc USING btree (estado);


--
-- Name: index_configuraciones_pc_on_persona_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_configuraciones_pc_on_persona_id ON public.configuraciones_pc USING btree (persona_id);


--
-- Name: index_conversaciones_on_carrito_compra_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_conversaciones_on_carrito_compra_id ON public.conversaciones USING btree (carrito_compra_id);


--
-- Name: index_conversaciones_on_comprador_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_conversaciones_on_comprador_id ON public.conversaciones USING btree (comprador_id);


--
-- Name: index_conversaciones_on_comprador_id_and_vendedor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_conversaciones_on_comprador_id_and_vendedor_id ON public.conversaciones USING btree (comprador_id, vendedor_id);


--
-- Name: index_conversaciones_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_conversaciones_on_producto_id ON public.conversaciones USING btree (producto_id);


--
-- Name: index_conversaciones_on_vendedor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_conversaciones_on_vendedor_id ON public.conversaciones USING btree (vendedor_id);


--
-- Name: index_detalle_compras_on_carrito_compra_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_detalle_compras_on_carrito_compra_id ON public.detalle_compras USING btree (carrito_compra_id);


--
-- Name: index_detalle_compras_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_detalle_compras_on_producto_id ON public.detalle_compras USING btree (producto_id);


--
-- Name: index_importaciones_steam_on_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_importaciones_steam_on_estado ON public.importaciones_steam USING btree (estado);


--
-- Name: index_importaciones_steam_on_juego_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_importaciones_steam_on_juego_id ON public.importaciones_steam USING btree (juego_id);


--
-- Name: index_juegos_on_nombre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_juegos_on_nombre ON public.juegos USING btree (nombre);


--
-- Name: index_juegos_on_steam_app_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_juegos_on_steam_app_id ON public.juegos USING btree (steam_app_id);


--
-- Name: index_mensajes_on_conversacion_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_mensajes_on_conversacion_id ON public.mensajes USING btree (conversacion_id);


--
-- Name: index_mensajes_on_emisor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_mensajes_on_emisor_id ON public.mensajes USING btree (emisor_id);


--
-- Name: index_mensajes_on_leido; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_mensajes_on_leido ON public.mensajes USING btree (leido);


--
-- Name: index_notificaciones_on_persona_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_notificaciones_on_persona_id ON public.notificaciones USING btree (persona_id);


--
-- Name: index_notificaciones_on_persona_id_and_leida; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_notificaciones_on_persona_id_and_leida ON public.notificaciones USING btree (persona_id, leida);


--
-- Name: index_persona_roles_on_persona_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_persona_roles_on_persona_id ON public.persona_roles USING btree (persona_id);


--
-- Name: index_persona_roles_on_role_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_persona_roles_on_role_id ON public.persona_roles USING btree (role_id);


--
-- Name: index_personas_on_correo_electronico; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_personas_on_correo_electronico ON public.personas USING btree (correo_electronico);


--
-- Name: index_personas_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_personas_on_email ON public.personas USING btree (email);


--
-- Name: index_personas_on_estado_vendedor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_personas_on_estado_vendedor ON public.personas USING btree (estado_vendedor);


--
-- Name: index_personas_on_reset_password_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_personas_on_reset_password_token ON public.personas USING btree (reset_password_token);


--
-- Name: index_personas_on_rut_unique_present; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_personas_on_rut_unique_present ON public.personas USING btree (rut) WHERE ((rut IS NOT NULL) AND ((rut)::text <> ''::text));


--
-- Name: index_personas_on_username; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_personas_on_username ON public.personas USING btree (username);


--
-- Name: index_productos_on_categoria; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_productos_on_categoria ON public.productos USING btree (categoria);


--
-- Name: index_productos_on_estado_publicacion; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_productos_on_estado_publicacion ON public.productos USING btree (estado_publicacion);


--
-- Name: index_productos_on_marca; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_productos_on_marca ON public.productos USING btree (marca);


--
-- Name: index_productos_on_vendedor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_productos_on_vendedor_id ON public.productos USING btree (vendedor_id);


--
-- Name: index_reclamos_on_administrador_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_administrador_id ON public.reclamos USING btree (administrador_id);


--
-- Name: index_reclamos_on_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_created_at ON public.reclamos USING btree (created_at);


--
-- Name: index_reclamos_on_detalle_compra_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_detalle_compra_id ON public.reclamos USING btree (detalle_compra_id);


--
-- Name: index_reclamos_on_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_estado ON public.reclamos USING btree (estado);


--
-- Name: index_reclamos_on_prioridad; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_prioridad ON public.reclamos USING btree (prioridad);


--
-- Name: index_reclamos_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_producto_id ON public.reclamos USING btree (producto_id);


--
-- Name: index_reclamos_on_reclamante_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_reclamante_id ON public.reclamos USING btree (reclamante_id);


--
-- Name: index_reclamos_on_tipo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_tipo ON public.reclamos USING btree (tipo);


--
-- Name: index_reclamos_on_vendedor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_reclamos_on_vendedor_id ON public.reclamos USING btree (vendedor_id);


--
-- Name: index_recomendacion_items_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_recomendacion_items_on_producto_id ON public.recomendacion_items USING btree (producto_id);


--
-- Name: index_recomendacion_items_on_recomendacion_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_recomendacion_items_on_recomendacion_id ON public.recomendacion_items USING btree (recomendacion_id);


--
-- Name: index_recomendaciones_on_juego_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_recomendaciones_on_juego_id ON public.recomendaciones USING btree (juego_id);


--
-- Name: index_recomendaciones_on_persona_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_recomendaciones_on_persona_id ON public.recomendaciones USING btree (persona_id);


--
-- Name: index_requisitos_juegos_on_juego_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_requisitos_juegos_on_juego_id ON public.requisitos_juegos USING btree (juego_id);


--
-- Name: index_requisitos_juegos_on_juego_id_and_preset_and_resolucion; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_requisitos_juegos_on_juego_id_and_preset_and_resolucion ON public.requisitos_juegos USING btree (juego_id, preset, resolucion);


--
-- Name: index_resenas_plataforma_on_persona_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resenas_plataforma_on_persona_id ON public.resenas_plataforma USING btree (persona_id);


--
-- Name: index_resenas_producto_on_comprador_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resenas_producto_on_comprador_id ON public.resenas_producto USING btree (comprador_id);


--
-- Name: index_resenas_producto_on_producto_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resenas_producto_on_producto_id ON public.resenas_producto USING btree (producto_id);


--
-- Name: index_resenas_vendedor_on_carrito_compra_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resenas_vendedor_on_carrito_compra_id ON public.resenas_vendedor USING btree (carrito_compra_id);


--
-- Name: index_resenas_vendedor_on_comprador_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resenas_vendedor_on_comprador_id ON public.resenas_vendedor USING btree (comprador_id);


--
-- Name: index_resenas_vendedor_on_vendedor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resenas_vendedor_on_vendedor_id ON public.resenas_vendedor USING btree (vendedor_id);


--
-- Name: carrito_compra_items fk_rails_0871478471; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra_items
    ADD CONSTRAINT fk_rails_0871478471 FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- Name: resenas_vendedor fk_rails_12dca0cd7c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_vendedor
    ADD CONSTRAINT fk_rails_12dca0cd7c FOREIGN KEY (comprador_id) REFERENCES public.personas(id);


--
-- Name: recomendaciones fk_rails_14b276e906; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendaciones
    ADD CONSTRAINT fk_rails_14b276e906 FOREIGN KEY (persona_id) REFERENCES public.personas(id);


--
-- Name: persona_roles fk_rails_1a57f0be3a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persona_roles
    ADD CONSTRAINT fk_rails_1a57f0be3a FOREIGN KEY (role_id) REFERENCES public.roles(id);


--
-- Name: mensajes fk_rails_23415d776a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mensajes
    ADD CONSTRAINT fk_rails_23415d776a FOREIGN KEY (emisor_id) REFERENCES public.personas(id);


--
-- Name: detalle_compras fk_rails_2f03f0538c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_compras
    ADD CONSTRAINT fk_rails_2f03f0538c FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- Name: resenas_vendedor fk_rails_45480789f5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_vendedor
    ADD CONSTRAINT fk_rails_45480789f5 FOREIGN KEY (conversacion_id) REFERENCES public.conversaciones(id);


--
-- Name: configuraciones_pc fk_rails_47fec542ce; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuraciones_pc
    ADD CONSTRAINT fk_rails_47fec542ce FOREIGN KEY (persona_id) REFERENCES public.personas(id);


--
-- Name: mensajes fk_rails_53ca1f0aa6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mensajes
    ADD CONSTRAINT fk_rails_53ca1f0aa6 FOREIGN KEY (conversacion_id) REFERENCES public.conversaciones(id);


--
-- Name: configuracion_items fk_rails_63e4d2a333; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion_items
    ADD CONSTRAINT fk_rails_63e4d2a333 FOREIGN KEY (configuracion_pc_id) REFERENCES public.configuraciones_pc(id);


--
-- Name: detalle_compras fk_rails_63e78e9bb7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_compras
    ADD CONSTRAINT fk_rails_63e78e9bb7 FOREIGN KEY (carrito_compra_id) REFERENCES public.carrito_compra(id);


--
-- Name: reclamos fk_rails_64fb044906; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos
    ADD CONSTRAINT fk_rails_64fb044906 FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- Name: resenas_vendedor fk_rails_6d373b9034; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_vendedor
    ADD CONSTRAINT fk_rails_6d373b9034 FOREIGN KEY (vendedor_id) REFERENCES public.personas(id);


--
-- Name: recomendaciones fk_rails_7d2f82c89c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendaciones
    ADD CONSTRAINT fk_rails_7d2f82c89c FOREIGN KEY (juego_id) REFERENCES public.juegos(id);


--
-- Name: conversaciones fk_rails_8535c0ff54; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversaciones
    ADD CONSTRAINT fk_rails_8535c0ff54 FOREIGN KEY (vendedor_id) REFERENCES public.personas(id);


--
-- Name: conversaciones fk_rails_85d7c1b833; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversaciones
    ADD CONSTRAINT fk_rails_85d7c1b833 FOREIGN KEY (comprador_id) REFERENCES public.personas(id);


--
-- Name: reclamos fk_rails_8b9ded452f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos
    ADD CONSTRAINT fk_rails_8b9ded452f FOREIGN KEY (vendedor_id) REFERENCES public.personas(id);


--
-- Name: reclamos fk_rails_942f71775b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos
    ADD CONSTRAINT fk_rails_942f71775b FOREIGN KEY (administrador_id) REFERENCES public.personas(id);


--
-- Name: resenas_producto fk_rails_99173e3339; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_producto
    ADD CONSTRAINT fk_rails_99173e3339 FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: resenas_producto fk_rails_a021323a68; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_producto
    ADD CONSTRAINT fk_rails_a021323a68 FOREIGN KEY (comprador_id) REFERENCES public.personas(id);


--
-- Name: productos fk_rails_a36ca7bc76; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.productos
    ADD CONSTRAINT fk_rails_a36ca7bc76 FOREIGN KEY (vendedor_id) REFERENCES public.personas(id);


--
-- Name: requisitos_juegos fk_rails_a3a0771f5b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.requisitos_juegos
    ADD CONSTRAINT fk_rails_a3a0771f5b FOREIGN KEY (juego_id) REFERENCES public.juegos(id);


--
-- Name: conversaciones fk_rails_a774e6038c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversaciones
    ADD CONSTRAINT fk_rails_a774e6038c FOREIGN KEY (carrito_compra_id) REFERENCES public.carrito_compra(id);


--
-- Name: notificaciones fk_rails_aeac03f31e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones
    ADD CONSTRAINT fk_rails_aeac03f31e FOREIGN KEY (persona_id) REFERENCES public.personas(id);


--
-- Name: resenas_vendedor fk_rails_bb2e088834; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_vendedor
    ADD CONSTRAINT fk_rails_bb2e088834 FOREIGN KEY (carrito_compra_id) REFERENCES public.carrito_compra(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: recomendacion_items fk_rails_c4409239ae; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendacion_items
    ADD CONSTRAINT fk_rails_c4409239ae FOREIGN KEY (recomendacion_id) REFERENCES public.recomendaciones(id);


--
-- Name: reclamos fk_rails_c62a06925d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos
    ADD CONSTRAINT fk_rails_c62a06925d FOREIGN KEY (detalle_compra_id) REFERENCES public.detalle_compras(id);


--
-- Name: carrito_compra_items fk_rails_cc359e934d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra_items
    ADD CONSTRAINT fk_rails_cc359e934d FOREIGN KEY (carrito_compra_id) REFERENCES public.carrito_compra(id) ON DELETE CASCADE;


--
-- Name: resenas_plataforma fk_rails_ce24880815; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resenas_plataforma
    ADD CONSTRAINT fk_rails_ce24880815 FOREIGN KEY (persona_id) REFERENCES public.personas(id);


--
-- Name: carrito_compra fk_rails_d480e6c714; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carrito_compra
    ADD CONSTRAINT fk_rails_d480e6c714 FOREIGN KEY (persona_id) REFERENCES public.personas(id) ON DELETE CASCADE;


--
-- Name: reclamos fk_rails_de2beb93af; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reclamos
    ADD CONSTRAINT fk_rails_de2beb93af FOREIGN KEY (reclamante_id) REFERENCES public.personas(id);


--
-- Name: conversaciones fk_rails_e7196371f2; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversaciones
    ADD CONSTRAINT fk_rails_e7196371f2 FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- Name: recomendacion_items fk_rails_efe3c79e6d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recomendacion_items
    ADD CONSTRAINT fk_rails_efe3c79e6d FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- Name: importaciones_steam fk_rails_f269ccf1d9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.importaciones_steam
    ADD CONSTRAINT fk_rails_f269ccf1d9 FOREIGN KEY (juego_id) REFERENCES public.juegos(id);


--
-- Name: persona_roles fk_rails_f8f202a1ec; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persona_roles
    ADD CONSTRAINT fk_rails_f8f202a1ec FOREIGN KEY (persona_id) REFERENCES public.personas(id);


--
-- Name: configuracion_items fk_rails_fd197b5658; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion_items
    ADD CONSTRAINT fk_rails_fd197b5658 FOREIGN KEY (producto_id) REFERENCES public.productos(id);


--
-- PostgreSQL database dump complete
--

\unrestrict Yn5CmeV6P5Dk2RbsZh5HNEyMT2ToOiPLavkPkNzlyuDacoBzwMCsp1N4oBqMZmT

