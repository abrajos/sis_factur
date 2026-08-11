CREATE OR REPLACE FUNCTION "factur"."ft_lectura_sel"(    
                p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
RETURNS character varying AS
$BODY$
/**************************************************************************
 SISTEMA:        Sistema de facturacion
 FUNCION:         factur.ft_lectura_sel
 DESCRIPCION:   Funcion que devuelve conjuntos de registros de las consultas relacionadas con la tabla 'factur.tlectura'
 AUTOR:          (admin)
 FECHA:            28-07-2026 03:45:55
 COMENTARIOS:    
***************************************************************************
 HISTORIAL DE MODIFICACIONES:
#ISSUE                FECHA                AUTOR                DESCRIPCION
 #0                28-07-2026 03:45:55    admin             Creacion    
 #
 ***************************************************************************/

DECLARE

    v_consulta            VARCHAR;
    v_parametros          RECORD;
    v_nombre_funcion      TEXT;
    v_resp                VARCHAR;
                
BEGIN

    v_nombre_funcion = 'factur.ft_lectura_sel';
    v_parametros = pxp.f_get_record(p_tabla);

    /*********************************    
     #TRANSACCION:  'FCT_lec_SEL'
     #DESCRIPCION:    Consulta de datos
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:45:55
    ***********************************/

    IF (p_transaccion='FCT_lec_SEL') THEN
                     
        BEGIN
            --Sentencia de la consulta
            v_consulta:='SELECT
                        lec.id_lectura,
                        lec.estado_reg,
                        lec.id_cliente,
                        lec.periodo_lec,
                        lec.gestion_lec,
                        lec.nro_cuenta,
                        lec.fecha_anterior,
                        lec.fecha_actual,
                        lec.lectura_anterior,
                        lec.lectura_actual,
                        lec.lecant_kwh,
                        lec.lecant_kvar,
                        lec.lectura_kwh,
                        lec.lectura_kvar,
                        lec.lectura_kw,
                        lec.consumo_cambio,
                        lec.consumo_peri,
                        lec.consumo_val,
                        lec.conexion_val,
                        lec.reconex_val,
                        lec.potencia_val,
                        lec.importe_dev,
                        lec.saldo_imp_dev,
                        lec.importe_total,
                        lec.fecha_vence,
                        lec.fecha_proxmed,
                        lec.fecha_proxemi,
                        lec.consumo_total,
                        lec.promedio_val,
                        lec.ultima_lectura,
                        lec.cantidad_periodo,
                        lec.saldo_credito,
                        lec.credito_pagado,
                        lec.tipo_lectura,
                        lec.periodo_corte,
                        lec.importe_interes,
                        lec.consumo_anterior,
                        lec.potencia_contratada,
                        lec.factor_potencia,
                        lec.nro_digitos,
                        lec.nrodig_kwh,
                        lec.nrodig_kvar,
                        lec.multi_kwh,
                        lec.multi_kvar,
                        lec.multi_kw,
                        lec.consumo_dev,
                        lec.id_categoria,
                        lec.cod_ubica,
                        lec.cambio_kvar,
                        lec.sw_potencia_maxima,
                        lec.id_lectura_fk,
                        lec.sw_debito_fiscal,
                        lec.restitucion,
                        lec.desc_restitucion,
                        lec.importe_dev_ap,
                        lec.saldo_imp_dev_ap,
                        lec.id_usuario_reg,
                        lec.fecha_reg,
                        lec.id_usuario_ai,
                        lec.usuario_ai,
                        lec.id_usuario_mod,
                        lec.fecha_mod,
                        usu1.cuenta as usr_reg,
                        usu2.cuenta as usr_mod    
                        FROM factur.tlectura lec
                        JOIN segu.tusuario usu1 ON usu1.id_usuario = lec.id_usuario_reg
                        LEFT JOIN segu.tusuario usu2 ON usu2.id_usuario = lec.id_usuario_mod
                        WHERE  ';
            
            --Definicion de la respuesta
            v_consulta:=v_consulta||v_parametros.filtro;
            v_consulta:=v_consulta||' order by ' ||v_parametros.ordenacion|| ' ' || v_parametros.dir_ordenacion || ' limit ' || v_parametros.cantidad || ' offset ' || v_parametros.puntero;

            --Devuelve la respuesta
            RETURN v_consulta;
                        
        END;

    /*********************************    
     #TRANSACCION:  'FCT_lec_CONT'
     #DESCRIPCION:    Conteo de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:45:55
    ***********************************/

    ELSIF (p_transaccion='FCT_lec_CONT') THEN

        BEGIN
            --Sentencia de la consulta de conteo de registros
            v_consulta:='SELECT COUNT(id_lectura)
                         FROM factur.tlectura lec
                         JOIN segu.tusuario usu1 ON usu1.id_usuario = lec.id_usuario_reg
                         LEFT JOIN segu.tusuario usu2 ON usu2.id_usuario = lec.id_usuario_mod
                         WHERE ';
            
            --Definicion de la respuesta            
            v_consulta:=v_consulta||v_parametros.filtro;

            --Devuelve la respuesta
            RETURN v_consulta;

        END;
                    
    ELSE
                         
        RAISE EXCEPTION 'Transaccion inexistente';
                             
    END IF;
                    
EXCEPTION
                    
    WHEN OTHERS THEN
            v_resp='';
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje',SQLERRM);
            v_resp = pxp.f_agrega_clave(v_resp,'codigo_error',SQLSTATE);
            v_resp = pxp.f_agrega_clave(v_resp,'procedimientos',v_nombre_funcion);
            RAISE EXCEPTION '%',v_resp;
END;
$BODY$
LANGUAGE 'plpgsql' VOLATILE
COST 100;
ALTER FUNCTION "factur"."ft_lectura_sel"(integer, integer, character varying, character varying) OWNER TO postgres;
