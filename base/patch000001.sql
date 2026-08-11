
/***********************************I-SCP-JMH-FACTUR-0-19/07/2026****************************************/
CREATE TABLE factur.id_lectura (
    id_lectura integer NOT NULL,
    id_cliente bigint NOT NULL,
    periodo_lec numeric(2,0) NOT NULL,
    gestion_lec numeric(4,0) NOT NULL,
    nro_cuenta integer NOT NULL,
    fecha_anterior date NOT NULL,
    fecha_actual date,
    lectura_anterior numeric(18,2) NOT NULL,
    lectura_actual numeric(18,2) NOT NULL,
    lecant_kwh numeric(18,2) NOT NULL,
    lecant_kvar numeric(18,2) NOT NULL,
    lectura_kwh numeric(18,2) NOT NULL,
    lectura_kvar numeric(18,2) DEFAULT 0 NOT NULL,
    lectura_kw numeric(18,2) NOT NULL,
    consumo_cambio numeric(10,2) NOT NULL,
    consumo_peri numeric(10,2) NOT NULL,
    consumo_val numeric(18,2) NOT NULL,
    conexion_val numeric(18,2) NOT NULL,
    reconex_val numeric(18,2) NOT NULL,
    potencia_val numeric(18,2) NOT NULL,
    importe_dev numeric(18,2) NOT NULL,
    saldo_imp_dev numeric(18,2) NOT NULL,
    importe_total numeric(18,2) NOT NULL,
    fecha_vence date,
    fecha_proxmed date,
    fecha_proxemi date,
    consumo_total numeric(10,2) NOT NULL,
    promedio_val numeric(18,2),
    ultima_lectura numeric(18,2),
    cantidad_periodo integer,
    saldo_credito numeric(18,2),
    credito_pagado numeric(18,2),
    tipo_lectura numeric(1,0),
    periodo_corte integer,
    importe_interes numeric(18,2),
    consumo_anterior numeric(18,2),
    potencia_contratada numeric(18,2),
    factor_potencia numeric(18,2),
    nro_digitos integer,
    nrodig_kwh integer,
    nrodig_kvar integer,
    multi_kwh numeric(18,2),
    multi_kvar numeric(18,2),
    multi_kw numeric(18,2),
    consumo_dev numeric(18,2),
    id_categoria integer NOT NULL,
    cod_ubica character varying(20),
    cambio_kvar numeric(18,2),
    sw_potencia_maxima character varying(2),
    id_lectura_fk integer,
    sw_debito_fiscal character varying(2) DEFAULT 'no'::character varying,
    restitucion numeric(3,2),
    desc_restitucion character varying(150),
    importe_dev_ap numeric(18,2) DEFAULT 0,
    saldo_imp_dev_ap numeric(18,2) DEFAULT 0
)
INHERITS (pxp.tbase);


ALTER TABLE factur.id_lectura OWNER TO postgres;

--
-- TOC entry 1180 (class 1259 OID 925210)
-- Name: id_lectura_id_lectura_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.id_lectura_id_lectura_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.id_lectura_id_lectura_seq OWNER TO postgres;

--
-- TOC entry 8587 (class 0 OID 0)
-- Dependencies: 1180
-- Name: id_lectura_id_lectura_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.id_lectura_id_lectura_seq OWNED BY factur.id_lectura.id_lectura;


--
-- TOC entry 1141 (class 1259 OID 924703)
-- Name: talimentador; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.talimentador (
    id_alimentador integer NOT NULL,
    cod_alimentador character varying(20) NOT NULL,
    id_subestacion integer,
    tension_operacion character varying(20)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.talimentador OWNER TO postgres;

--
-- TOC entry 1140 (class 1259 OID 924701)
-- Name: table_id_alimentador_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.table_id_alimentador_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.table_id_alimentador_seq OWNER TO postgres;

--
-- TOC entry 8588 (class 0 OID 0)
-- Dependencies: 1140
-- Name: table_id_alimentador_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.table_id_alimentador_seq OWNED BY factur.talimentador.id_alimentador;


--
-- TOC entry 1143 (class 1259 OID 924725)
-- Name: tcategoria; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tcategoria (
    id_categoria integer NOT NULL,
    id_cuenta integer,
    desc_categoria character varying(100) NOT NULL,
    importe_garantia numeric(18,2) NOT NULL,
    estado numeric(1,0),
    id_param integer NOT NULL,
    sw_industrial character varying(2) DEFAULT 'no'::character varying NOT NULL,
    tiempo_factor_consumo numeric(18,10),
    sw_lectura_potencia_contratada character varying(6)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tcategoria OWNER TO postgres;

--
-- TOC entry 1142 (class 1259 OID 924723)
-- Name: tcategoria_id_categoria_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tcategoria_id_categoria_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tcategoria_id_categoria_seq OWNER TO postgres;

--
-- TOC entry 8589 (class 0 OID 0)
-- Dependencies: 1142
-- Name: tcategoria_id_categoria_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tcategoria_id_categoria_seq OWNED BY factur.tcategoria.id_categoria;


--
-- TOC entry 1145 (class 1259 OID 924761)
-- Name: tcausa; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tcausa (
    id_causa integer NOT NULL,
    tipo character varying(50) NOT NULL,
    codigo integer NOT NULL,
    descripcion_causa character varying(100) NOT NULL,
    fk_id_causa integer,
    id_usr_mod integer,
    estado numeric(1,0) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tcausa OWNER TO postgres;

--
-- TOC entry 1144 (class 1259 OID 924759)
-- Name: tcausa_id_causa_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tcausa_id_causa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tcausa_id_causa_seq OWNER TO postgres;

--
-- TOC entry 8590 (class 0 OID 0)
-- Dependencies: 1144
-- Name: tcausa_id_causa_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tcausa_id_causa_seq OWNED BY factur.tcausa.id_causa;


--
-- TOC entry 1147 (class 1259 OID 924783)
-- Name: tcentro_transformacion; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tcentro_transformacion (
    fecha_mod timestamp without time zone DEFAULT now(),
    id_centro_tranformacion integer NOT NULL,
    codigo_centro character varying(20),
    id_equipo_proteccion integer,
    tipo character varying(20),
    tension_primaria character varying(20),
    tension_secundaria character varying(20),
    potencia numeric(20,2),
    marca character varying(50),
    nro_serie character varying(20),
    caracteristica character varying(100),
    direccion character varying(200),
    propietario character varying(100),
    tipo_propiedad character varying(20),
    tipo_uso character varying(20),
    nivel_calidad character varying(20),
    id_lugar integer,
    tipo_tension character varying(20),
    relacion_pts numeric(20,2),
    relacion_cts numeric(20,2)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tcentro_transformacion OWNER TO postgres;

--
-- TOC entry 1146 (class 1259 OID 924781)
-- Name: tcentro_transformacion_id_centro_tranformacion_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tcentro_transformacion_id_centro_tranformacion_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tcentro_transformacion_id_centro_tranformacion_seq OWNER TO postgres;

--
-- TOC entry 8591 (class 0 OID 0)
-- Dependencies: 1146
-- Name: tcentro_transformacion_id_centro_tranformacion_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tcentro_transformacion_id_centro_tranformacion_seq OWNED BY factur.tcentro_transformacion.id_centro_tranformacion;


--
-- TOC entry 1149 (class 1259 OID 924808)
-- Name: tclie_desc; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tclie_desc (
    id_clie_desc integer NOT NULL,
    id_cliente bigint NOT NULL,
    id_descuento integer NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tclie_desc OWNER TO postgres;

--
-- TOC entry 1151 (class 1259 OID 924832)
-- Name: tclie_desc_histo; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tclie_desc_histo (
    id_clie_desc_histo integer NOT NULL,
    id_clie_desc bigint NOT NULL,
    id_cliente bigint NOT NULL,
    id_descuento integer NOT NULL,
    estado character varying(10),
    id_usr_elim character varying(100),
    fecha_elim date
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tclie_desc_histo OWNER TO postgres;

--
-- TOC entry 1150 (class 1259 OID 924830)
-- Name: tclie_desc_histo_id_clie_desc_histo_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tclie_desc_histo_id_clie_desc_histo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tclie_desc_histo_id_clie_desc_histo_seq OWNER TO postgres;

--
-- TOC entry 8592 (class 0 OID 0)
-- Dependencies: 1150
-- Name: tclie_desc_histo_id_clie_desc_histo_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tclie_desc_histo_id_clie_desc_histo_seq OWNED BY factur.tclie_desc_histo.id_clie_desc_histo;


--
-- TOC entry 1148 (class 1259 OID 924806)
-- Name: tclie_desc_id_clie_desc_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tclie_desc_id_clie_desc_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tclie_desc_id_clie_desc_seq OWNER TO postgres;

--
-- TOC entry 8593 (class 0 OID 0)
-- Dependencies: 1148
-- Name: tclie_desc_id_clie_desc_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tclie_desc_id_clie_desc_seq OWNED BY factur.tclie_desc.id_clie_desc;


--
-- TOC entry 1153 (class 1259 OID 924854)
-- Name: tclie_tasa; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tclie_tasa (
    id_clie_tasa integer NOT NULL,
    id_cliente bigint NOT NULL,
    id_tasa integer NOT NULL,
    sw_aplica character varying(2) DEFAULT 'no'::character varying NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tclie_tasa OWNER TO postgres;

--
-- TOC entry 1152 (class 1259 OID 924852)
-- Name: tclie_tasa_id_clie_tasa_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tclie_tasa_id_clie_tasa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tclie_tasa_id_clie_tasa_seq OWNER TO postgres;

--
-- TOC entry 8594 (class 0 OID 0)
-- Dependencies: 1152
-- Name: tclie_tasa_id_clie_tasa_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tclie_tasa_id_clie_tasa_seq OWNED BY factur.tclie_tasa.id_clie_tasa;


--
-- TOC entry 1155 (class 1259 OID 924877)
-- Name: tcliente; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tcliente (
    id_cliente integer NOT NULL,
    id_categoria integer NOT NULL,
    id_ruta integer NOT NULL,
    id_param integer NOT NULL,
    nro_cuenta integer NOT NULL,
    nro_cuenta_ant character varying(20),
    cod_ubica character varying(20) NOT NULL,
    nombre character varying(20),
    paterno character varying(20),
    materno character varying(20),
    doc_iden character varying(15),
    fecha_naci date,
    telefono integer NOT NULL,
    celular integer NOT NULL,
    direccion character varying(150) NOT NULL,
    descripcion_dire character varying(300),
    nomb_elec character varying(100) NOT NULL,
    nombre_factura character varying(100) NOT NULL,
    nro_nit numeric(12,0) NOT NULL,
    repre_legal character varying(30) NOT NULL,
    docid_legal character varying(15) NOT NULL,
    poten_instalada numeric(8,2) NOT NULL,
    poten_contratada numeric(8,2) NOT NULL,
    tension character varying(20) NOT NULL,
    cod_transforma character varying(10),
    tipo_medidor numeric(1,0) NOT NULL,
    capacidad character varying(20) NOT NULL,
    disyuntor integer NOT NULL,
    relacion_cts1 numeric(18,2) NOT NULL,
    relacion_cts2 numeric(18,2) NOT NULL,
    relacion_pts1 numeric(18,2) NOT NULL,
    relacion_pts2 numeric(18,2) NOT NULL,
    importe_garantia numeric(18,2) NOT NULL,
    importe_conex numeric(8,2) NOT NULL,
    marca_med character varying(20) NOT NULL,
    nroserie_med character varying(18) NOT NULL,
    nro_digitos integer NOT NULL,
    marca_cts character varying(18),
    nroserie_cts character varying(18),
    marca_pts character varying(18),
    nroserie_pts character varying(18),
    marca_medact character varying(18),
    nroserie_medact character varying(18),
    marca_medreac character varying(18),
    nroserie_medreac character varying(18),
    multi_kwh numeric(18,2) NOT NULL,
    multi_kvar numeric(18,2) NOT NULL,
    multi_kw numeric(18,2) NOT NULL,
    nrodig_kwh integer NOT NULL,
    nrodig_kvar integer NOT NULL,
    fecha_hora_instala timestamp without time zone,
    fases_1r character varying(2) DEFAULT 'no'::character varying NOT NULL,
    fases_2s character varying(2) DEFAULT 'no'::character varying NOT NULL,
    fases_3t character varying(2) DEFAULT 'no'::character varying NOT NULL,
    fases_n character varying(2) DEFAULT 'no'::character varying NOT NULL,
    nroserie_med2 character varying(18) NOT NULL,
    nroserie_cts2 character varying(18) NOT NULL,
    nroserie_medact2 character varying(18) NOT NULL,
    nroserie_medreac2 character varying(18) NOT NULL,
    nro_precinto character varying(20),
    sw_activa character varying(2) DEFAULT 'no'::character varying NOT NULL,
    sw_libre character varying(2) DEFAULT 'no'::character varying NOT NULL,
    sw_bajatemp character varying(2) DEFAULT 'no'::character varying NOT NULL,
    sw_bajadef character varying(2) DEFAULT 'no'::character varying NOT NULL,
    nroserie_pts2 character varying(18) NOT NULL,
    razon_social character varying(100) DEFAULT ' '::character varying,
    casada character varying(20) DEFAULT ' '::character varying,
    id_trafo integer,
    id_lugar integer,
    mes_deuda character varying DEFAULT ''::character varying NOT NULL,
    sw_debito_fiscal character varying(2) DEFAULT 'no'::character varying,
    id_ruta_b integer,
    observaciones text,
    tipo_identificacion character varying(5) DEFAULT 'CID'::character varying,
    distancia_trafo numeric(18,2),
    tipo_suministro character varying(5) DEFAULT 'BT'::character varying,
    tipo_medicion character varying(5),
    tipo_consumidor character varying(1) DEFAULT 'M'::character varying,
    id_poste integer,
    dist_poste double precision,
    lug_expedido character varying(2),
    id_regional integer,
    coord_x numeric(17,9) DEFAULT 0,
    coord_y numeric(17,9) DEFAULT 0,
    coord_z numeric(17,9) DEFAULT 0
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tcliente OWNER TO postgres;

--
-- TOC entry 1154 (class 1259 OID 924875)
-- Name: tcliente_id_cliente_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tcliente_id_cliente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tcliente_id_cliente_seq OWNER TO postgres;

--
-- TOC entry 8595 (class 0 OID 0)
-- Dependencies: 1154
-- Name: tcliente_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tcliente_id_cliente_seq OWNED BY factur.tcliente.id_cliente;


--
-- TOC entry 1157 (class 1259 OID 924920)
-- Name: tcod_gescom; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tcod_gescom (
    id_cod_gescom integer NOT NULL,
    descripcion character varying(100) NOT NULL,
    codigo integer NOT NULL,
    fk_id_cod_gescom integer,
    tipo_codigo numeric(1,0) NOT NULL,
    estado numeric(1,0) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tcod_gescom OWNER TO postgres;

--
-- TOC entry 1156 (class 1259 OID 924918)
-- Name: tcod_gescom_id_cod_gescom_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tcod_gescom_id_cod_gescom_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tcod_gescom_id_cod_gescom_seq OWNER TO postgres;

--
-- TOC entry 8596 (class 0 OID 0)
-- Dependencies: 1156
-- Name: tcod_gescom_id_cod_gescom_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tcod_gescom_id_cod_gescom_seq OWNED BY factur.tcod_gescom.id_cod_gescom;


--
-- TOC entry 1159 (class 1259 OID 924942)
-- Name: tcodigo_ireegular; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tcodigo_ireegular (
    id_cod_irre integer NOT NULL,
    desc_cod_irre character varying(50) NOT NULL,
    sw_aviso character varying(2) DEFAULT 'no'::character varying NOT NULL,
    estado numeric(1,0) NOT NULL,
    id_param integer NOT NULL,
    codigo character varying(5),
    tipo_lectura numeric(1,0) NOT NULL,
    condicion_logica text,
    id_cod_gescom integer,
    descripcion text
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tcodigo_ireegular OWNER TO postgres;

--
-- TOC entry 1158 (class 1259 OID 924940)
-- Name: tcodigo_ireegular_id_cod_irre_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tcodigo_ireegular_id_cod_irre_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tcodigo_ireegular_id_cod_irre_seq OWNER TO postgres;

--
-- TOC entry 8597 (class 0 OID 0)
-- Dependencies: 1158
-- Name: tcodigo_ireegular_id_cod_irre_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tcodigo_ireegular_id_cod_irre_seq OWNED BY factur.tcodigo_ireegular.id_cod_irre;


--
-- TOC entry 1161 (class 1259 OID 924968)
-- Name: tdescuento; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tdescuento (
    id_descuento integer NOT NULL,
    id_param integer,
    desc_descuento character varying(100) NOT NULL,
    porcentaje numeric(10,4) DEFAULT 0 NOT NULL,
    consumo numeric(18,0) NOT NULL,
    sw_maximo character varying(2) DEFAULT 'no'::character varying NOT NULL,
    sw_general character varying(2) DEFAULT 'no'::character varying NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tdescuento OWNER TO postgres;

--
-- TOC entry 1160 (class 1259 OID 924966)
-- Name: tdescuento_id_descuento_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tdescuento_id_descuento_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tdescuento_id_descuento_seq OWNER TO postgres;

--
-- TOC entry 8598 (class 0 OID 0)
-- Dependencies: 1160
-- Name: tdescuento_id_descuento_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tdescuento_id_descuento_seq OWNED BY factur.tdescuento.id_descuento;


--
-- TOC entry 1163 (class 1259 OID 924993)
-- Name: tfactor_index; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tfactor_index (
    id_fac_index integer NOT NULL,
    id_param integer NOT NULL,
    valor_index numeric(18,5) NOT NULL,
    gestion numeric(4,0) NOT NULL,
    periodo numeric(2,0) DEFAULT 0 NOT NULL,
    valor_index_2 numeric(18,5) DEFAULT 0 NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tfactor_index OWNER TO postgres;

--
-- TOC entry 1162 (class 1259 OID 924991)
-- Name: tfactor_index_id_fac_index_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tfactor_index_id_fac_index_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tfactor_index_id_fac_index_seq OWNER TO postgres;

--
-- TOC entry 8599 (class 0 OID 0)
-- Dependencies: 1162
-- Name: tfactor_index_id_fac_index_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tfactor_index_id_fac_index_seq OWNED BY factur.tfactor_index.id_fac_index;


--
-- TOC entry 1165 (class 1259 OID 925017)
-- Name: tfecha; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tfecha (
    id_fecha integer NOT NULL,
    id_param integer NOT NULL,
    fecha date NOT NULL,
    tipo_fecha numeric(2,0) NOT NULL,
    desc_fecha character varying(200)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tfecha OWNER TO postgres;

--
-- TOC entry 1164 (class 1259 OID 925015)
-- Name: tfecha_id_fecha_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tfecha_id_fecha_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tfecha_id_fecha_seq OWNER TO postgres;

--
-- TOC entry 8600 (class 0 OID 0)
-- Dependencies: 1164
-- Name: tfecha_id_fecha_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tfecha_id_fecha_seq OWNED BY factur.tfecha.id_fecha;


--
-- TOC entry 1167 (class 1259 OID 925042)
-- Name: tfuncionario; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tfuncionario (
    id_funcionario integer NOT NULL,
    id_empleado integer NOT NULL,
    tipo_funcion numeric(1,0) NOT NULL,
    estado numeric(1,0) NOT NULL,
    id_param integer NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tfuncionario OWNER TO postgres;

--
-- TOC entry 1166 (class 1259 OID 925040)
-- Name: tfuncionario_id_funcionario_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tfuncionario_id_funcionario_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tfuncionario_id_funcionario_seq OWNER TO postgres;

--
-- TOC entry 8601 (class 0 OID 0)
-- Dependencies: 1166
-- Name: tfuncionario_id_funcionario_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tfuncionario_id_funcionario_seq OWNED BY factur.tfuncionario.id_funcionario;


--
-- TOC entry 1169 (class 1259 OID 925064)
-- Name: tlec_cambio; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tlec_cambio (
    id_cambio integer NOT NULL,
    id_lectura bigint NOT NULL,
    lec_anterior numeric(18,2) NOT NULL,
    lec_cambio numeric(18,2) NOT NULL,
    fecha_cambio timestamp without time zone NOT NULL,
    consumo_cambio numeric(18,2) NOT NULL,
    tipo_cambio numeric(1,0) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tlec_cambio OWNER TO postgres;

--
-- TOC entry 1168 (class 1259 OID 925062)
-- Name: tlec_cambio_id_cambio_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tlec_cambio_id_cambio_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tlec_cambio_id_cambio_seq OWNER TO postgres;

--
-- TOC entry 8602 (class 0 OID 0)
-- Dependencies: 1168
-- Name: tlec_cambio_id_cambio_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tlec_cambio_id_cambio_seq OWNED BY factur.tlec_cambio.id_cambio;


--
-- TOC entry 1171 (class 1259 OID 925086)
-- Name: tlec_consumo; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tlec_consumo (
    id_lec_consumo integer NOT NULL,
    id_cliente bigint,
    consumo1 numeric(18,2),
    consumo2 numeric(18,2),
    consumo3 numeric(18,2),
    consumo4 numeric(18,2),
    consumo5 numeric(18,2),
    consumo6 numeric(18,2)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tlec_consumo OWNER TO postgres;

--
-- TOC entry 1170 (class 1259 OID 925084)
-- Name: tlec_consumo_id_lec_consumo_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tlec_consumo_id_lec_consumo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tlec_consumo_id_lec_consumo_seq OWNER TO postgres;

--
-- TOC entry 8603 (class 0 OID 0)
-- Dependencies: 1170
-- Name: tlec_consumo_id_lec_consumo_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tlec_consumo_id_lec_consumo_seq OWNED BY factur.tlec_consumo.id_lec_consumo;


--
-- TOC entry 1173 (class 1259 OID 925108)
-- Name: tlec_desc; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tlec_desc (
    id_lec_desc integer NOT NULL,
    id_lectura bigint NOT NULL,
    id_descuento integer NOT NULL,
    desc_porcen numeric(10,4) DEFAULT 0 NOT NULL,
    desc_importe numeric(18,2) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tlec_desc OWNER TO postgres;

--
-- TOC entry 1172 (class 1259 OID 925106)
-- Name: tlec_desc_id_lec_desc_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tlec_desc_id_lec_desc_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tlec_desc_id_lec_desc_seq OWNER TO postgres;

--
-- TOC entry 8604 (class 0 OID 0)
-- Dependencies: 1172
-- Name: tlec_desc_id_lec_desc_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tlec_desc_id_lec_desc_seq OWNED BY factur.tlec_desc.id_lec_desc;


--
-- TOC entry 1175 (class 1259 OID 925142)
-- Name: tlec_irregular; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tlec_irregular (
    id_lec_irre integer NOT NULL,
    id_lectura bigint NOT NULL,
    id_cod_irre integer NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tlec_irregular OWNER TO postgres;

--
-- TOC entry 1174 (class 1259 OID 925140)
-- Name: tlec_irregular_id_lec_irre_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tlec_irregular_id_lec_irre_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tlec_irregular_id_lec_irre_seq OWNER TO postgres;

--
-- TOC entry 8605 (class 0 OID 0)
-- Dependencies: 1174
-- Name: tlec_irregular_id_lec_irre_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tlec_irregular_id_lec_irre_seq OWNED BY factur.tlec_irregular.id_lec_irre;


--
-- TOC entry 1177 (class 1259 OID 925164)
-- Name: tlec_observaciones; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tlec_observaciones (
    id_lec_observacion integer NOT NULL,
    id_lectura bigint NOT NULL,
    observacion text NOT NULL,
    tipo_observacion numeric(1,0),
    lecturado numeric(1,0)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tlec_observaciones OWNER TO postgres;

--
-- TOC entry 1176 (class 1259 OID 925162)
-- Name: tlec_observaciones_id_lec_observacion_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tlec_observaciones_id_lec_observacion_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tlec_observaciones_id_lec_observacion_seq OWNER TO postgres;

--
-- TOC entry 8606 (class 0 OID 0)
-- Dependencies: 1176
-- Name: tlec_observaciones_id_lec_observacion_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tlec_observaciones_id_lec_observacion_seq OWNED BY factur.tlec_observaciones.id_lec_observacion;


--
-- TOC entry 1179 (class 1259 OID 925189)
-- Name: tlec_tasa; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tlec_tasa (
    id_lectasa integer NOT NULL,
    id_lectura bigint NOT NULL,
    id_tasa integer NOT NULL,
    tasa_porcen numeric(10,4) DEFAULT 0 NOT NULL,
    tasa_importe numeric(18,2) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tlec_tasa OWNER TO postgres;

--
-- TOC entry 1178 (class 1259 OID 925187)
-- Name: tlec_tasa_id_lectasa_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tlec_tasa_id_lectasa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tlec_tasa_id_lectasa_seq OWNER TO postgres;

--
-- TOC entry 8607 (class 0 OID 0)
-- Dependencies: 1178
-- Name: tlec_tasa_id_lectasa_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tlec_tasa_id_lectasa_seq OWNED BY factur.tlec_tasa.id_lectasa;


--
-- TOC entry 1183 (class 1259 OID 925254)
-- Name: tmarca_medidor; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tmarca_medidor (
    id_marca_medidor integer NOT NULL,
    denominacion character varying(100) NOT NULL,
    industria character varying(100)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tmarca_medidor OWNER TO postgres;

--
-- TOC entry 1182 (class 1259 OID 925252)
-- Name: tmarca_medidor_id_marca_medidor_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tmarca_medidor_id_marca_medidor_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tmarca_medidor_id_marca_medidor_seq OWNER TO postgres;

--
-- TOC entry 8608 (class 0 OID 0)
-- Dependencies: 1182
-- Name: tmarca_medidor_id_marca_medidor_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tmarca_medidor_id_marca_medidor_seq OWNED BY factur.tmarca_medidor.id_marca_medidor;


--
-- TOC entry 1185 (class 1259 OID 925279)
-- Name: tmedidor; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tmedidor (
    id_medidor integer NOT NULL,
    id_param integer NOT NULL,
    tipo_medidor numeric(1,0) NOT NULL,
    marca character varying(20) NOT NULL,
    nro_serie character varying(20) NOT NULL,
    nro_digitos integer NOT NULL,
    capacidad character varying(20) NOT NULL,
    costo numeric(18,2) NOT NULL,
    sw_instalado character varying(2) DEFAULT 'no'::character varying NOT NULL,
    sw_pertenece character varying(2) DEFAULT 'no'::character varying NOT NULL,
    id_nro_tramite bigint
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tmedidor OWNER TO postgres;

--
-- TOC entry 1184 (class 1259 OID 925277)
-- Name: tmedidor_id_medidor_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tmedidor_id_medidor_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tmedidor_id_medidor_seq OWNER TO postgres;

--
-- TOC entry 8609 (class 0 OID 0)
-- Dependencies: 1184
-- Name: tmedidor_id_medidor_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tmedidor_id_medidor_seq OWNED BY factur.tmedidor.id_medidor;


--
-- TOC entry 1187 (class 1259 OID 925303)
-- Name: torigen; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.torigen (
    id_origen integer NOT NULL,
    tipo character varying(20) NOT NULL,
    codigo integer NOT NULL,
    descripcion_origen character varying(50) NOT NULL,
    fk_id_origen integer,
    estado numeric(1,0) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.torigen OWNER TO postgres;

--
-- TOC entry 1186 (class 1259 OID 925301)
-- Name: torigen_id_origen_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.torigen_id_origen_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.torigen_id_origen_seq OWNER TO postgres;

--
-- TOC entry 8610 (class 0 OID 0)
-- Dependencies: 1186
-- Name: torigen_id_origen_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.torigen_id_origen_seq OWNED BY factur.torigen.id_origen;


--
-- TOC entry 1189 (class 1259 OID 925325)
-- Name: tparametro; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tparametro (
    id_param integer NOT NULL,
    id_fina_regi_prog_proy_acti integer,
    id_moneda integer NOT NULL,
    periodo numeric(2,0) NOT NULL,
    gestion numeric(4,0) NOT NULL,
    ciudad character varying(30) NOT NULL,
    tasa_interes numeric(10,4) DEFAULT 0 NOT NULL,
    nro_recibo integer NOT NULL,
    nro_tramite integer NOT NULL,
    nro_servicio integer NOT NULL,
    nro_venta integer NOT NULL,
    nro_contrato integer NOT NULL,
    nro_cuenta integer NOT NULL,
    representante character varying(70),
    doc_iden character varying(20),
    firma_tramite character varying(70),
    ci_tramite character varying(20),
    nro_reclamo_02 integer DEFAULT 1,
    nro_reclamo_03 integer DEFAULT 1,
    id_depto_regional integer,
    lugar character varying(50),
    codigo_sistema character varying(5),
    direccion_sucursal character varying(255),
    telefono_sucursal character varying(20),
    ubicacion_sucursal character varying(200),
    sis_facturacion_cobranza integer,
    nro_sucursal_distribucion integer,
    cod_empresa character varying(1),
    tiene_caja character varying(5) DEFAULT 'no'::character varying,
    telefono_odeco character varying(20),
    celular_odeco character varying(20)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tparametro OWNER TO postgres;

--
-- TOC entry 1188 (class 1259 OID 925323)
-- Name: tparametro_id_param_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tparametro_id_param_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tparametro_id_param_seq OWNER TO postgres;

--
-- TOC entry 8611 (class 0 OID 0)
-- Dependencies: 1188
-- Name: tparametro_id_param_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tparametro_id_param_seq OWNED BY factur.tparametro.id_param;


--
-- TOC entry 1191 (class 1259 OID 925354)
-- Name: tposte; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tposte (
    id_poste integer NOT NULL,
    codigo_poste character varying(20) NOT NULL,
    id_centro_transformacion integer,
    tipo character varying(100),
    estructura_bt character varying(200),
    estructura_mt character varying(200),
    id_lugar integer NOT NULL,
    id_trafo integer,
    dist_postante double precision
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tposte OWNER TO postgres;

--
-- TOC entry 1190 (class 1259 OID 925352)
-- Name: tposte_id_poste_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tposte_id_poste_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tposte_id_poste_seq OWNER TO postgres;

--
-- TOC entry 8612 (class 0 OID 0)
-- Dependencies: 1190
-- Name: tposte_id_poste_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tposte_id_poste_seq OWNED BY factur.tposte.id_poste;


--
-- TOC entry 1193 (class 1259 OID 925381)
-- Name: tregional; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.tregional (
    id_regional integer NOT NULL,
    nombre_regional character varying(100) NOT NULL,
    direccion character varying(200),
    estado numeric(1,0) NOT NULL,
    sw_debito_fiscal character varying(2)
)
INHERITS (pxp.tbase);


ALTER TABLE factur.tregional OWNER TO postgres;

--
-- TOC entry 1192 (class 1259 OID 925379)
-- Name: tregional_id_regional_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.tregional_id_regional_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.tregional_id_regional_seq OWNER TO postgres;

--
-- TOC entry 8613 (class 0 OID 0)
-- Dependencies: 1192
-- Name: tregional_id_regional_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.tregional_id_regional_seq OWNED BY factur.tregional.id_regional;


--
-- TOC entry 1195 (class 1259 OID 925408)
-- Name: truta; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.truta (
    id_ruta integer NOT NULL,
    id_funcionario integer,
    cod_ruta character varying(15) NOT NULL,
    desc_ruta character varying(150) NOT NULL,
    id_param integer,
    sw_proceso character varying(2) DEFAULT 'no'::character varying NOT NULL,
    fecha_lectura date,
    fecha_vence date,
    fecha_proxmed date,
    fecha_proxemi date,
    fecha_factura date,
    maximo_clientes integer,
    fecha_anterior date,
    sin_lectura integer,
    clientes integer,
    id_municipio integer,
    sw_debito_fiscal character varying(2) DEFAULT 'no'::character varying NOT NULL,
    zona_ruta numeric(1,0),
    id_zona integer
)
INHERITS (pxp.tbase);


ALTER TABLE factur.truta OWNER TO postgres;

--
-- TOC entry 1194 (class 1259 OID 925406)
-- Name: truta_id_ruta_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.truta_id_ruta_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.truta_id_ruta_seq OWNER TO postgres;

--
-- TOC entry 8614 (class 0 OID 0)
-- Dependencies: 1194
-- Name: truta_id_ruta_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.truta_id_ruta_seq OWNED BY factur.truta.id_ruta;


--
-- TOC entry 1201 (class 1259 OID 933464)
-- Name: ttarifa; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.ttarifa (
    id_tarifa integer NOT NULL,
    id_categoria integer NOT NULL,
    desc_tarifa character varying(100) NOT NULL,
    valor_ini integer NOT NULL,
    valor_final integer NOT NULL,
    importe_tarifa numeric(18,3) NOT NULL,
    estado numeric(1,0),
    sw_potencia character varying(2) DEFAULT 'no'::character varying NOT NULL,
    tipo_tarifa numeric(1,0) NOT NULL,
    fecha_vigencia date,
    factor_indexacion numeric(1,0) DEFAULT 1 NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.ttarifa OWNER TO postgres;

--
-- TOC entry 1200 (class 1259 OID 933462)
-- Name: ttarifa_id_tarifa_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.ttarifa_id_tarifa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.ttarifa_id_tarifa_seq OWNER TO postgres;

--
-- TOC entry 8615 (class 0 OID 0)
-- Dependencies: 1200
-- Name: ttarifa_id_tarifa_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.ttarifa_id_tarifa_seq OWNED BY factur.ttarifa.id_tarifa;


--
-- TOC entry 1203 (class 1259 OID 983238)
-- Name: ttarifa_index; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.ttarifa_index (
    id_tarifa_index integer NOT NULL,
    id_fac_index integer NOT NULL,
    id_tarifa integer NOT NULL,
    importe_index numeric NOT NULL,
    gestion integer,
    periodo integer
)
INHERITS (pxp.tbase);


ALTER TABLE factur.ttarifa_index OWNER TO postgres;

--
-- TOC entry 1202 (class 1259 OID 983236)
-- Name: ttarifa_index_id_tarifa_index_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.ttarifa_index_id_tarifa_index_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.ttarifa_index_id_tarifa_index_seq OWNER TO postgres;

--
-- TOC entry 8616 (class 0 OID 0)
-- Dependencies: 1202
-- Name: ttarifa_index_id_tarifa_index_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.ttarifa_index_id_tarifa_index_seq OWNED BY factur.ttarifa_index.id_tarifa_index;


--
-- TOC entry 1197 (class 1259 OID 925435)
-- Name: ttasa; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.ttasa (
    id_tasa integer NOT NULL,
    id_param integer,
    desc_tasa character varying(100) NOT NULL,
    tasa_porcen numeric(10,4) DEFAULT 0 NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.ttasa OWNER TO postgres;

--
-- TOC entry 1196 (class 1259 OID 925433)
-- Name: ttasa_id_tasa_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.ttasa_id_tasa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.ttasa_id_tasa_seq OWNER TO postgres;

--
-- TOC entry 8617 (class 0 OID 0)
-- Dependencies: 1196
-- Name: ttasa_id_tasa_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.ttasa_id_tasa_seq OWNED BY factur.ttasa.id_tasa;


--
-- TOC entry 1199 (class 1259 OID 925480)
-- Name: ttramite_log_fs; Type: TABLE; Schema: factur; Owner: postgres
--

CREATE TABLE factur.ttramite_log_fs (
    id_log_fs integer NOT NULL,
    id_nro_tramite bigint NOT NULL,
    fecha_solicitud_anterior timestamp(0) without time zone NOT NULL,
    motivo_cambio_fecha text NOT NULL,
    fecha_cambio timestamp(0) without time zone NOT NULL,
    usuario character varying(50) NOT NULL
)
INHERITS (pxp.tbase);


ALTER TABLE factur.ttramite_log_fs OWNER TO postgres;

--
-- TOC entry 1198 (class 1259 OID 925478)
-- Name: ttramite_log_fs_id_log_fs_seq; Type: SEQUENCE; Schema: factur; Owner: postgres
--

CREATE SEQUENCE factur.ttramite_log_fs_id_log_fs_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE factur.ttramite_log_fs_id_log_fs_seq OWNER TO postgres;

--
-- TOC entry 8618 (class 0 OID 0)
-- Dependencies: 1198
-- Name: ttramite_log_fs_id_log_fs_seq; Type: SEQUENCE OWNED BY; Schema: factur; Owner: postgres
--

ALTER SEQUENCE factur.ttramite_log_fs_id_log_fs_seq OWNED BY factur.ttramite_log_fs.id_log_fs;


--
-- TOC entry 8217 (class 2604 OID 925215)
-- Name: id_lectura fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.id_lectura ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8218 (class 2604 OID 925216)
-- Name: id_lectura fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.id_lectura ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8219 (class 2604 OID 925217)
-- Name: id_lectura estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.id_lectura ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8220 (class 2604 OID 925218)
-- Name: id_lectura id_lectura; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.id_lectura ALTER COLUMN id_lectura SET DEFAULT nextval('factur.id_lectura_id_lectura_seq'::regclass);


--
-- TOC entry 8109 (class 2604 OID 924706)
-- Name: talimentador fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.talimentador ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8110 (class 2604 OID 924707)
-- Name: talimentador fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.talimentador ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8111 (class 2604 OID 924708)
-- Name: talimentador estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.talimentador ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8112 (class 2604 OID 924709)
-- Name: talimentador id_alimentador; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.talimentador ALTER COLUMN id_alimentador SET DEFAULT nextval('factur.table_id_alimentador_seq'::regclass);


--
-- TOC entry 8113 (class 2604 OID 924728)
-- Name: tcategoria fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcategoria ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8114 (class 2604 OID 924729)
-- Name: tcategoria fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcategoria ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8115 (class 2604 OID 924730)
-- Name: tcategoria estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcategoria ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8116 (class 2604 OID 924731)
-- Name: tcategoria id_categoria; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcategoria ALTER COLUMN id_categoria SET DEFAULT nextval('factur.tcategoria_id_categoria_seq'::regclass);


--
-- TOC entry 8118 (class 2604 OID 924764)
-- Name: tcausa fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcausa ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8119 (class 2604 OID 924765)
-- Name: tcausa fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcausa ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8120 (class 2604 OID 924766)
-- Name: tcausa estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcausa ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8121 (class 2604 OID 924767)
-- Name: tcausa id_causa; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcausa ALTER COLUMN id_causa SET DEFAULT nextval('factur.tcausa_id_causa_seq'::regclass);


--
-- TOC entry 8122 (class 2604 OID 924786)
-- Name: tcentro_transformacion fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcentro_transformacion ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8124 (class 2604 OID 924788)
-- Name: tcentro_transformacion estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcentro_transformacion ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8125 (class 2604 OID 924789)
-- Name: tcentro_transformacion id_centro_tranformacion; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcentro_transformacion ALTER COLUMN id_centro_tranformacion SET DEFAULT nextval('factur.tcentro_transformacion_id_centro_tranformacion_seq'::regclass);


--
-- TOC entry 8126 (class 2604 OID 924811)
-- Name: tclie_desc fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8127 (class 2604 OID 924812)
-- Name: tclie_desc fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8128 (class 2604 OID 924813)
-- Name: tclie_desc estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8129 (class 2604 OID 924814)
-- Name: tclie_desc id_clie_desc; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc ALTER COLUMN id_clie_desc SET DEFAULT nextval('factur.tclie_desc_id_clie_desc_seq'::regclass);


--
-- TOC entry 8130 (class 2604 OID 924835)
-- Name: tclie_desc_histo fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc_histo ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8131 (class 2604 OID 924836)
-- Name: tclie_desc_histo fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc_histo ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8132 (class 2604 OID 924837)
-- Name: tclie_desc_histo estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc_histo ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8133 (class 2604 OID 924838)
-- Name: tclie_desc_histo id_clie_desc_histo; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc_histo ALTER COLUMN id_clie_desc_histo SET DEFAULT nextval('factur.tclie_desc_histo_id_clie_desc_histo_seq'::regclass);


--
-- TOC entry 8134 (class 2604 OID 924857)
-- Name: tclie_tasa fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_tasa ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8135 (class 2604 OID 924858)
-- Name: tclie_tasa fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_tasa ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8136 (class 2604 OID 924859)
-- Name: tclie_tasa estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_tasa ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8137 (class 2604 OID 924860)
-- Name: tclie_tasa id_clie_tasa; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_tasa ALTER COLUMN id_clie_tasa SET DEFAULT nextval('factur.tclie_tasa_id_clie_tasa_seq'::regclass);


--
-- TOC entry 8139 (class 2604 OID 924880)
-- Name: tcliente fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcliente ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8140 (class 2604 OID 924881)
-- Name: tcliente fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcliente ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8141 (class 2604 OID 924882)
-- Name: tcliente estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcliente ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8142 (class 2604 OID 924883)
-- Name: tcliente id_cliente; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcliente ALTER COLUMN id_cliente SET DEFAULT nextval('factur.tcliente_id_cliente_seq'::regclass);


--
-- TOC entry 8161 (class 2604 OID 924923)
-- Name: tcod_gescom fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcod_gescom ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8162 (class 2604 OID 924924)
-- Name: tcod_gescom fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcod_gescom ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8163 (class 2604 OID 924925)
-- Name: tcod_gescom estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcod_gescom ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8164 (class 2604 OID 924926)
-- Name: tcod_gescom id_cod_gescom; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcod_gescom ALTER COLUMN id_cod_gescom SET DEFAULT nextval('factur.tcod_gescom_id_cod_gescom_seq'::regclass);


--
-- TOC entry 8165 (class 2604 OID 924945)
-- Name: tcodigo_ireegular fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcodigo_ireegular ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8166 (class 2604 OID 924946)
-- Name: tcodigo_ireegular fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcodigo_ireegular ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8167 (class 2604 OID 924947)
-- Name: tcodigo_ireegular estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcodigo_ireegular ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8168 (class 2604 OID 924948)
-- Name: tcodigo_ireegular id_cod_irre; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcodigo_ireegular ALTER COLUMN id_cod_irre SET DEFAULT nextval('factur.tcodigo_ireegular_id_cod_irre_seq'::regclass);


--
-- TOC entry 8170 (class 2604 OID 924971)
-- Name: tdescuento fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tdescuento ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8171 (class 2604 OID 924972)
-- Name: tdescuento fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tdescuento ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8172 (class 2604 OID 924973)
-- Name: tdescuento estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tdescuento ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8173 (class 2604 OID 924974)
-- Name: tdescuento id_descuento; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tdescuento ALTER COLUMN id_descuento SET DEFAULT nextval('factur.tdescuento_id_descuento_seq'::regclass);


--
-- TOC entry 8177 (class 2604 OID 924996)
-- Name: tfactor_index fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfactor_index ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8178 (class 2604 OID 924997)
-- Name: tfactor_index fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfactor_index ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8179 (class 2604 OID 924998)
-- Name: tfactor_index estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfactor_index ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8180 (class 2604 OID 924999)
-- Name: tfactor_index id_fac_index; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfactor_index ALTER COLUMN id_fac_index SET DEFAULT nextval('factur.tfactor_index_id_fac_index_seq'::regclass);


--
-- TOC entry 8183 (class 2604 OID 925020)
-- Name: tfecha fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfecha ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8184 (class 2604 OID 925021)
-- Name: tfecha fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfecha ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8185 (class 2604 OID 925022)
-- Name: tfecha estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfecha ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8186 (class 2604 OID 925023)
-- Name: tfecha id_fecha; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfecha ALTER COLUMN id_fecha SET DEFAULT nextval('factur.tfecha_id_fecha_seq'::regclass);


--
-- TOC entry 8187 (class 2604 OID 925045)
-- Name: tfuncionario fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfuncionario ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8188 (class 2604 OID 925046)
-- Name: tfuncionario fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfuncionario ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8189 (class 2604 OID 925047)
-- Name: tfuncionario estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfuncionario ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8190 (class 2604 OID 925048)
-- Name: tfuncionario id_funcionario; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfuncionario ALTER COLUMN id_funcionario SET DEFAULT nextval('factur.tfuncionario_id_funcionario_seq'::regclass);


--
-- TOC entry 8191 (class 2604 OID 925067)
-- Name: tlec_cambio fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_cambio ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8192 (class 2604 OID 925068)
-- Name: tlec_cambio fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_cambio ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8193 (class 2604 OID 925069)
-- Name: tlec_cambio estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_cambio ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8194 (class 2604 OID 925070)
-- Name: tlec_cambio id_cambio; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_cambio ALTER COLUMN id_cambio SET DEFAULT nextval('factur.tlec_cambio_id_cambio_seq'::regclass);


--
-- TOC entry 8195 (class 2604 OID 925089)
-- Name: tlec_consumo fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_consumo ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8196 (class 2604 OID 925090)
-- Name: tlec_consumo fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_consumo ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8197 (class 2604 OID 925091)
-- Name: tlec_consumo estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_consumo ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8198 (class 2604 OID 925092)
-- Name: tlec_consumo id_lec_consumo; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_consumo ALTER COLUMN id_lec_consumo SET DEFAULT nextval('factur.tlec_consumo_id_lec_consumo_seq'::regclass);


--
-- TOC entry 8199 (class 2604 OID 925111)
-- Name: tlec_desc fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_desc ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8200 (class 2604 OID 925112)
-- Name: tlec_desc fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_desc ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8201 (class 2604 OID 925113)
-- Name: tlec_desc estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_desc ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8202 (class 2604 OID 925114)
-- Name: tlec_desc id_lec_desc; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_desc ALTER COLUMN id_lec_desc SET DEFAULT nextval('factur.tlec_desc_id_lec_desc_seq'::regclass);


--
-- TOC entry 8204 (class 2604 OID 925145)
-- Name: tlec_irregular fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_irregular ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8205 (class 2604 OID 925146)
-- Name: tlec_irregular fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_irregular ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8206 (class 2604 OID 925147)
-- Name: tlec_irregular estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_irregular ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8207 (class 2604 OID 925148)
-- Name: tlec_irregular id_lec_irre; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_irregular ALTER COLUMN id_lec_irre SET DEFAULT nextval('factur.tlec_irregular_id_lec_irre_seq'::regclass);


--
-- TOC entry 8208 (class 2604 OID 925167)
-- Name: tlec_observaciones fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_observaciones ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8209 (class 2604 OID 925168)
-- Name: tlec_observaciones fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_observaciones ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8210 (class 2604 OID 925169)
-- Name: tlec_observaciones estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_observaciones ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8211 (class 2604 OID 925170)
-- Name: tlec_observaciones id_lec_observacion; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_observaciones ALTER COLUMN id_lec_observacion SET DEFAULT nextval('factur.tlec_observaciones_id_lec_observacion_seq'::regclass);


--
-- TOC entry 8212 (class 2604 OID 925192)
-- Name: tlec_tasa fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_tasa ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8213 (class 2604 OID 925193)
-- Name: tlec_tasa fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_tasa ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8214 (class 2604 OID 925194)
-- Name: tlec_tasa estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_tasa ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8215 (class 2604 OID 925195)
-- Name: tlec_tasa id_lectasa; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_tasa ALTER COLUMN id_lectasa SET DEFAULT nextval('factur.tlec_tasa_id_lectasa_seq'::regclass);


--
-- TOC entry 8225 (class 2604 OID 925257)
-- Name: tmarca_medidor fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmarca_medidor ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8226 (class 2604 OID 925258)
-- Name: tmarca_medidor fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmarca_medidor ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8227 (class 2604 OID 925259)
-- Name: tmarca_medidor estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmarca_medidor ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8228 (class 2604 OID 925260)
-- Name: tmarca_medidor id_marca_medidor; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmarca_medidor ALTER COLUMN id_marca_medidor SET DEFAULT nextval('factur.tmarca_medidor_id_marca_medidor_seq'::regclass);


--
-- TOC entry 8229 (class 2604 OID 925282)
-- Name: tmedidor fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmedidor ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8230 (class 2604 OID 925283)
-- Name: tmedidor fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmedidor ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8231 (class 2604 OID 925284)
-- Name: tmedidor estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmedidor ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8232 (class 2604 OID 925285)
-- Name: tmedidor id_medidor; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmedidor ALTER COLUMN id_medidor SET DEFAULT nextval('factur.tmedidor_id_medidor_seq'::regclass);


--
-- TOC entry 8235 (class 2604 OID 925306)
-- Name: torigen fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.torigen ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8236 (class 2604 OID 925307)
-- Name: torigen fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.torigen ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8237 (class 2604 OID 925308)
-- Name: torigen estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.torigen ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8238 (class 2604 OID 925309)
-- Name: torigen id_origen; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.torigen ALTER COLUMN id_origen SET DEFAULT nextval('factur.torigen_id_origen_seq'::regclass);


--
-- TOC entry 8239 (class 2604 OID 925328)
-- Name: tparametro fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tparametro ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8240 (class 2604 OID 925329)
-- Name: tparametro fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tparametro ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8241 (class 2604 OID 925330)
-- Name: tparametro estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tparametro ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8242 (class 2604 OID 925331)
-- Name: tparametro id_param; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tparametro ALTER COLUMN id_param SET DEFAULT nextval('factur.tparametro_id_param_seq'::regclass);


--
-- TOC entry 8247 (class 2604 OID 925357)
-- Name: tposte fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tposte ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8248 (class 2604 OID 925358)
-- Name: tposte fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tposte ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8249 (class 2604 OID 925359)
-- Name: tposte estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tposte ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8250 (class 2604 OID 925360)
-- Name: tposte id_poste; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tposte ALTER COLUMN id_poste SET DEFAULT nextval('factur.tposte_id_poste_seq'::regclass);


--
-- TOC entry 8251 (class 2604 OID 925384)
-- Name: tregional fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tregional ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8252 (class 2604 OID 925385)
-- Name: tregional fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tregional ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8253 (class 2604 OID 925386)
-- Name: tregional estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tregional ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8254 (class 2604 OID 925387)
-- Name: tregional id_regional; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tregional ALTER COLUMN id_regional SET DEFAULT nextval('factur.tregional_id_regional_seq'::regclass);


--
-- TOC entry 8255 (class 2604 OID 925411)
-- Name: truta fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.truta ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8256 (class 2604 OID 925412)
-- Name: truta fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.truta ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8257 (class 2604 OID 925413)
-- Name: truta estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.truta ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8258 (class 2604 OID 925414)
-- Name: truta id_ruta; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.truta ALTER COLUMN id_ruta SET DEFAULT nextval('factur.truta_id_ruta_seq'::regclass);


--
-- TOC entry 8270 (class 2604 OID 933467)
-- Name: ttarifa fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8271 (class 2604 OID 933468)
-- Name: ttarifa fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8272 (class 2604 OID 933469)
-- Name: ttarifa estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8273 (class 2604 OID 933470)
-- Name: ttarifa id_tarifa; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa ALTER COLUMN id_tarifa SET DEFAULT nextval('factur.ttarifa_id_tarifa_seq'::regclass);


--
-- TOC entry 8276 (class 2604 OID 983241)
-- Name: ttarifa_index fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa_index ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8277 (class 2604 OID 983242)
-- Name: ttarifa_index fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa_index ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8278 (class 2604 OID 983243)
-- Name: ttarifa_index estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa_index ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8279 (class 2604 OID 983244)
-- Name: ttarifa_index id_tarifa_index; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa_index ALTER COLUMN id_tarifa_index SET DEFAULT nextval('factur.ttarifa_index_id_tarifa_index_seq'::regclass);


--
-- TOC entry 8261 (class 2604 OID 925438)
-- Name: ttasa fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttasa ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8262 (class 2604 OID 925439)
-- Name: ttasa fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttasa ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8263 (class 2604 OID 925440)
-- Name: ttasa estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttasa ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8264 (class 2604 OID 925441)
-- Name: ttasa id_tasa; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttasa ALTER COLUMN id_tasa SET DEFAULT nextval('factur.ttasa_id_tasa_seq'::regclass);


--
-- TOC entry 8266 (class 2604 OID 925483)
-- Name: ttramite_log_fs fecha_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttramite_log_fs ALTER COLUMN fecha_reg SET DEFAULT now();


--
-- TOC entry 8267 (class 2604 OID 925484)
-- Name: ttramite_log_fs fecha_mod; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttramite_log_fs ALTER COLUMN fecha_mod SET DEFAULT now();


--
-- TOC entry 8268 (class 2604 OID 925485)
-- Name: ttramite_log_fs estado_reg; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttramite_log_fs ALTER COLUMN estado_reg SET DEFAULT 'activo'::character varying;


--
-- TOC entry 8269 (class 2604 OID 925486)
-- Name: ttramite_log_fs id_log_fs; Type: DEFAULT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttramite_log_fs ALTER COLUMN id_log_fs SET DEFAULT nextval('factur.ttramite_log_fs_id_log_fs_seq'::regclass);


--
-- TOC entry 8321 (class 2606 OID 925227)
-- Name: id_lectura id_lectura_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.id_lectura
    ADD CONSTRAINT id_lectura_pkey PRIMARY KEY (id_lectura);


--
-- TOC entry 8281 (class 2606 OID 924711)
-- Name: talimentador table_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.talimentador
    ADD CONSTRAINT table_pkey PRIMARY KEY (id_alimentador);


--
-- TOC entry 8283 (class 2606 OID 924734)
-- Name: tcategoria tcategoria_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcategoria
    ADD CONSTRAINT tcategoria_pkey PRIMARY KEY (id_categoria);


--
-- TOC entry 8285 (class 2606 OID 924769)
-- Name: tcausa tcausa_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcausa
    ADD CONSTRAINT tcausa_pkey PRIMARY KEY (id_causa);


--
-- TOC entry 8287 (class 2606 OID 924794)
-- Name: tcentro_transformacion tcentro_transformacion_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcentro_transformacion
    ADD CONSTRAINT tcentro_transformacion_pkey PRIMARY KEY (id_centro_tranformacion);


--
-- TOC entry 8291 (class 2606 OID 924840)
-- Name: tclie_desc_histo tclie_desc_histo_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc_histo
    ADD CONSTRAINT tclie_desc_histo_pkey PRIMARY KEY (id_clie_desc_histo);


--
-- TOC entry 8289 (class 2606 OID 924816)
-- Name: tclie_desc tclie_desc_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_desc
    ADD CONSTRAINT tclie_desc_pkey PRIMARY KEY (id_clie_desc);


--
-- TOC entry 8293 (class 2606 OID 924863)
-- Name: tclie_tasa tclie_tasa_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tclie_tasa
    ADD CONSTRAINT tclie_tasa_pkey PRIMARY KEY (id_clie_tasa);


--
-- TOC entry 8295 (class 2606 OID 924906)
-- Name: tcliente tcliente_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcliente
    ADD CONSTRAINT tcliente_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 8297 (class 2606 OID 924928)
-- Name: tcod_gescom tcod_gescom_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcod_gescom
    ADD CONSTRAINT tcod_gescom_pkey PRIMARY KEY (id_cod_gescom);


--
-- TOC entry 8299 (class 2606 OID 924954)
-- Name: tcodigo_ireegular tcodigo_ireegular_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tcodigo_ireegular
    ADD CONSTRAINT tcodigo_ireegular_pkey PRIMARY KEY (id_cod_irre);


--
-- TOC entry 8301 (class 2606 OID 924979)
-- Name: tdescuento tdescuento_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tdescuento
    ADD CONSTRAINT tdescuento_pkey PRIMARY KEY (id_descuento);


--
-- TOC entry 8303 (class 2606 OID 925003)
-- Name: tfactor_index tfactor_index_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfactor_index
    ADD CONSTRAINT tfactor_index_pkey PRIMARY KEY (id_fac_index);


--
-- TOC entry 8305 (class 2606 OID 925028)
-- Name: tfecha tfecha_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfecha
    ADD CONSTRAINT tfecha_pkey PRIMARY KEY (id_fecha);


--
-- TOC entry 8307 (class 2606 OID 925050)
-- Name: tfuncionario tfuncionario_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tfuncionario
    ADD CONSTRAINT tfuncionario_pkey PRIMARY KEY (id_funcionario);


--
-- TOC entry 8309 (class 2606 OID 925072)
-- Name: tlec_cambio tlec_cambio_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_cambio
    ADD CONSTRAINT tlec_cambio_pkey PRIMARY KEY (id_cambio);


--
-- TOC entry 8311 (class 2606 OID 925094)
-- Name: tlec_consumo tlec_consumo_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_consumo
    ADD CONSTRAINT tlec_consumo_pkey PRIMARY KEY (id_lec_consumo);


--
-- TOC entry 8313 (class 2606 OID 925117)
-- Name: tlec_desc tlec_desc_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_desc
    ADD CONSTRAINT tlec_desc_pkey PRIMARY KEY (id_lec_desc);


--
-- TOC entry 8315 (class 2606 OID 925150)
-- Name: tlec_irregular tlec_irregular_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_irregular
    ADD CONSTRAINT tlec_irregular_pkey PRIMARY KEY (id_lec_irre);


--
-- TOC entry 8317 (class 2606 OID 925175)
-- Name: tlec_observaciones tlec_observaciones_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_observaciones
    ADD CONSTRAINT tlec_observaciones_pkey PRIMARY KEY (id_lec_observacion);


--
-- TOC entry 8319 (class 2606 OID 925198)
-- Name: tlec_tasa tlec_tasa_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tlec_tasa
    ADD CONSTRAINT tlec_tasa_pkey PRIMARY KEY (id_lectasa);


--
-- TOC entry 8323 (class 2606 OID 925265)
-- Name: tmarca_medidor tmarca_medidor_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmarca_medidor
    ADD CONSTRAINT tmarca_medidor_pkey PRIMARY KEY (id_marca_medidor);


--
-- TOC entry 8325 (class 2606 OID 925289)
-- Name: tmedidor tmedidor_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tmedidor
    ADD CONSTRAINT tmedidor_pkey PRIMARY KEY (id_medidor);


--
-- TOC entry 8327 (class 2606 OID 925311)
-- Name: torigen torigen_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.torigen
    ADD CONSTRAINT torigen_pkey PRIMARY KEY (id_origen);


--
-- TOC entry 8329 (class 2606 OID 925340)
-- Name: tparametro tparametro_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tparametro
    ADD CONSTRAINT tparametro_pkey PRIMARY KEY (id_param);


--
-- TOC entry 8331 (class 2606 OID 925365)
-- Name: tposte tposte_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tposte
    ADD CONSTRAINT tposte_pkey PRIMARY KEY (id_poste);


--
-- TOC entry 8333 (class 2606 OID 925392)
-- Name: tregional tregional_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.tregional
    ADD CONSTRAINT tregional_pkey PRIMARY KEY (id_regional);


--
-- TOC entry 8335 (class 2606 OID 925421)
-- Name: truta truta_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.truta
    ADD CONSTRAINT truta_pkey PRIMARY KEY (id_ruta);


--
-- TOC entry 8343 (class 2606 OID 983249)
-- Name: ttarifa_index ttarifa_index_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa_index
    ADD CONSTRAINT ttarifa_index_pkey PRIMARY KEY (id_tarifa_index);


--
-- TOC entry 8341 (class 2606 OID 933474)
-- Name: ttarifa ttarifa_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa
    ADD CONSTRAINT ttarifa_pkey PRIMARY KEY (id_tarifa);


--
-- TOC entry 8337 (class 2606 OID 925444)
-- Name: ttasa ttasa_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttasa
    ADD CONSTRAINT ttasa_pkey PRIMARY KEY (id_tasa);


--
-- TOC entry 8339 (class 2606 OID 925491)
-- Name: ttramite_log_fs ttramite_log_fs_pkey; Type: CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttramite_log_fs
    ADD CONSTRAINT ttramite_log_fs_pkey PRIMARY KEY (id_log_fs);


--
-- TOC entry 8344 (class 2606 OID 981901)
-- Name: ttarifa ttarifa_fk_id_categoria; Type: FK CONSTRAINT; Schema: factur; Owner: postgres
--

ALTER TABLE ONLY factur.ttarifa
    ADD CONSTRAINT ttarifa_fk_id_categoria FOREIGN KEY (id_categoria) REFERENCES factur.tcategoria(id_categoria);


-- Completed on 2026-07-19 09:31:04

/***********************************F-SCP-JMH-FACTUR-0-19/07/2026****************************************/


/***********************************I-SCP-VAZB-FACTUR-0-25/07/2026****************************************/
ALTER TABLE factur.tdescuento ADD sw_uso varchar NULL;
COMMENT ON COLUMN factur.tdescuento.sw_uso IS 'Flagdeterminado para considerar uso de descuento en casos de excepcion';
ALTER TABLE factur.tdescuento ADD uso_monto numeric NULL;
COMMENT ON COLUMN factur.tdescuento.uso_monto IS 'Determina el monto o porcentaje a descontar de cada clientes relaconados a algun proceso (cobros multas u otros)';
/***********************************F-SCP-VAZB-FACTUR-0-25/07/2026****************************************/


/***********************************I-SCP-VAZB-FACTUR-0-27/07/2026****************************************/
CREATE TABLE factur.tlectura (
  id_lectura serial4 NOT NULL,
  id_cliente int4 NOT NULL,
  periodo_lec int4 NOT NULL,
  gestion_lec int4 NOT NULL,
  nro_cuenta int4 NOT NULL,
  fecha_anterior date NOT NULL,
  fecha_actual date NULL,
  lectura_anterior int4 NOT NULL,
  lectura_actual int4 NOT NULL,
  lecant_kwh int4 NOT NULL,
  lecant_kvar int4 NOT NULL,
  lectura_kwh int4 NOT NULL,
  lectura_kvar int4 DEFAULT 0 not null,
  lectura_kw int4 NOT NULL,
  consumo_cambio numeric(10,2) NOT NULL,
  consumo_peri numeric(10,2) NOT NULL,
  consumo_val int4 NOT NULL,
  conexion_val int4 NOT NULL,
  reconex_val int4 NOT NULL,
  potencia_val int4 NOT NULL,
  importe_dev int4 NOT NULL,
  saldo_imp_dev int4 NOT NULL,
  importe_total int4 NOT NULL,
  fecha_vence date NULL,
  fecha_proxmed date NULL,
  fecha_proxemi date NULL,
  consumo_total numeric(10,2) NOT NULL,
  promedio_val int4 NULL,
  ultima_lectura int4 NULL,
  cantidad_periodo int4 NULL,
  saldo_credito int4 NULL,
  credito_pagado int4 NULL,
  tipo_lectura numeric(1) NULL,
  periodo_corte int4 NULL,
  importe_interes int4 NULL,
  consumo_anterior int4 NULL,
  potencia_contratada int4 NULL,
  factor_potencia int4 NULL,
  nro_digitos int4 NULL,
  nrodig_kwh int4 NULL,
  nrodig_kvar int4 NULL,
  multi_kwh int4 NULL,
  multi_kvar int4 NULL,
  multi_kw int4 NULL,
  consumo_dev int4 NULL,
  id_categoria int4 NOT NULL,
  cod_ubica varchar(20) NULL,
  cambio_kvar int4 NULL,
  sw_potencia_maxima varchar(2) NULL,
  id_lectura_fk int4 NULL,
  sw_debito_fiscal varchar(2) DEFAULT 'no'::character varying NOT NULL,
  restitucion numeric(3,2) NULL,
  desc_restitucion varchar(150) NULL, 
  importe_dev_ap numeric(18,2) DEFAULT 0 NULL,
  saldo_imp_dev_ap numeric(18,2) DEFAULT 0 NULL,
  CONSTRAINT tlectura_pkey PRIMARY KEY (id_lectura)
)
INHERITS (pxp.tbase);

create table factur.tproce_lectura (
  id_proce_lectura serial4 NOT NULL,
  id_lectura int4 not null, 
  id_categoria int4 not null,
  nro_cuenta int4 not null,
  codigo_ubica varchar(20) not null,
  clie_nombre text not null,
  clie_direccion varchar(150) not null,
  nroserie_med varchar(18) not null,
  clie_nronit numeric(12,0) not null,
  clie_nomfac varchar(100) not null,
  desc_categoria varchar(50) not null,
  nro_digitos int4 not null,
  fecha_anterior date not null,
  fecha_actual date not null,
  lectura_anterior numeric(18,2) not null,
  lectura_actual numeric(18,2) not null,
  lectura_segunda numeric(18,2) not null,
  lecant_kwh numeric(18,2) not null,
  lecant_kvar numeric(18,2) not null,
  lectura_kwh numeric(18,2) not null,
  lectura_kvar numeric(18,2) not null,
  lectura_kw numeric(18,2) not null,
  consumo_cambio numeric(18,2) not null,
  consumo_peri numeric(18,2) not null,
  consumo_total numeric(18,2) not null,
  consumo_val numeric(18,2) not null,
  conexion_val numeric(18,2) not null,
  reconex_val numeric(18,2) not null,
  potencia_val numeric(18,2) not null,
  importe_total numeric(18,2) not null,
  importe_dev numeric(18,2) not null,
  saldo_imp_dev numeric(18,2) not null,
  fecha_vence date not null,
  fecha_proxmed date not null,
  fecha_proxemi date not null,
  id_ruta int4 null,
  id_ap_lectura int4 null,
  nrodig_kwh int4 not null,
  nrodig_kvar int4 not null,
  multi_kwh numeric(18,2) not null,
  multi_kvar numeric(18,2) not null,
  multi_kw numeric(18,2) not null,
  promedio_val numeric(18,2) null,
  ultima_lectura numeric(18,2) null,
  cantidad_periodo int4 null,
  saldo_credito numeric(18,2) null,
  credito_pagado numeric(18,2) null,
  tipo_lectura numeric(1,0) null,
  periodo_corte int4 null,
  importe_interes numeric(18,2) null,
  consumo_anterior numeric(18,2) null,
  potencia_contratada numeric(18,2) null,
  factor_potencia numeric(18,2) null,
  nro_cuenta_ant varchar(20) null,
  consumo_promedio numeric(18,2) null,
  consumo_dev numeric(18,2) null,
  lec_realizada numeric(2,0) null,
  mes_deuda varchar(36) null,
  id_cliente int4 null,
  cambio_kvar numeric(18,2) null,
  id_ruta_b int4 null,
  CONSTRAINT tproce_lectura_pkey PRIMARY KEY (id_proce_lectura)
)
INHERITS (pxp.tbase);

/***********************************F-SCP-VAZB-FACTUR-0-27/07/2026****************************************/

/***********************************I-SCP-VAZB-FACTUR-0-29/07/2026****************************************/
ALTER TABLE factur.tproce_lectura ADD CONSTRAINT tproce_lectura_truta_fk FOREIGN KEY (id_ruta) REFERENCES factur.truta(id_ruta);

/***********************************F-SCP-VAZB-FACTUR-0-29/07/2026****************************************/