CREATE OR REPLACE FUNCTION "factur"."ft_proce_lectura_sel"(    
                p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
RETURNS character varying AS
$BODY$
/**************************************************************************
 SISTEMA:        Sistema de facturacion
 FUNCION:         factur.ft_proce_lectura_sel
 DESCRIPCION:   Funcion que devuelve conjuntos de registros de las consultas relacionadas con la tabla 'factur.tproce_lectura'
 AUTOR:          (admin)
 FECHA:            28-07-2026 03:46:03
 COMENTARIOS:    
***************************************************************************
 HISTORIAL DE MODIFICACIONES:
#ISSUE                FECHA                AUTOR                DESCRIPCION
 #0                28-07-2026 03:46:03    admin             Creacion    
 #
 ***************************************************************************/

DECLARE

    v_consulta            VARCHAR;
    v_parametros          RECORD;
    v_nombre_funcion      TEXT;
    v_resp                VARCHAR;
                
BEGIN

    v_nombre_funcion = 'factur.ft_proce_lectura_sel';
    v_parametros = pxp.f_get_record(p_tabla);

    /*********************************    
     #TRANSACCION:  'FCT_prolec_SEL'
     #DESCRIPCION:    Consulta de datos
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:46:03
    ***********************************/

    IF (p_transaccion='FCT_prolec_SEL') THEN
                     
        BEGIN
            --Sentencia de la consulta
            v_consulta:='SELECT
                        prolec.id_proce_lectura,
                        prolec.estado_reg,
                        prolec.id_lectura,
                        prolec.id_categoria,
                        prolec.nro_cuenta,
                        prolec.codigo_ubica,
                        prolec.clie_nombre,
                        prolec.clie_direccion,
                        prolec.nroserie_med,
                        prolec.clie_nronit,
                        prolec.clie_nomfac,
                        prolec.desc_categoria,
                        prolec.nro_digitos,
                        prolec.fecha_anterior,
                        prolec.fecha_actual,
                        prolec.lectura_anterior,
                        prolec.lectura_actual,
                        prolec.lectura_segunda,
                        prolec.lecant_kwh,
                        prolec.lecant_kvar,
                        prolec.lectura_kwh,
                        prolec.lectura_kvar,
                        prolec.lectura_kw,
                        prolec.consumo_cambio,
                        prolec.consumo_peri,
                        prolec.consumo_total,
                        prolec.consumo_val,
                        prolec.conexion_val,
                        prolec.reconex_val,
                        prolec.potencia_val,
                        prolec.importe_total,
                        prolec.importe_dev,
                        prolec.saldo_imp_dev,
                        prolec.fecha_vence,
                        prolec.fecha_proxmed,
                        prolec.fecha_proxemi,
                        prolec.id_ruta,
                        prolec.id_ap_lectura,
                        prolec.nrodig_kwh,
                        prolec.nrodig_kvar,
                        prolec.multi_kwh,
                        prolec.multi_kvar,
                        prolec.multi_kw,
                        prolec.promedio_val,
                        prolec.ultima_lectura,
                        prolec.cantidad_periodo,
                        prolec.saldo_credito,
                        prolec.credito_pagado,
                        prolec.tipo_lectura,
                        prolec.periodo_corte,
                        prolec.importe_interes,
                        prolec.consumo_anterior,
                        prolec.potencia_contratada,
                        prolec.factor_potencia,
                        prolec.nro_cuenta_ant,
                        prolec.consumo_promedio,
                        prolec.consumo_dev,
                        prolec.lec_realizada,
                        prolec.mes_deuda,
                        prolec.id_cliente,
                        prolec.cambio_kvar,
                        prolec.id_ruta_b,
                        prolec.id_usuario_reg,
                        prolec.fecha_reg,
                        prolec.id_usuario_ai,
                        prolec.usuario_ai,
                        prolec.id_usuario_mod,
                        prolec.fecha_mod,
                        usu1.cuenta as usr_reg,
                        usu2.cuenta as usr_mod    
                        FROM factur.tproce_lectura prolec
                        JOIN segu.tusuario usu1 ON usu1.id_usuario = prolec.id_usuario_reg
                        LEFT JOIN segu.tusuario usu2 ON usu2.id_usuario = prolec.id_usuario_mod
                        WHERE  ';
            
            --Definicion de la respuesta
            v_consulta:=v_consulta||v_parametros.filtro;
            v_consulta:=v_consulta||' order by ' ||v_parametros.ordenacion|| ' ' || v_parametros.dir_ordenacion || ' limit ' || v_parametros.cantidad || ' offset ' || v_parametros.puntero;

            --Devuelve la respuesta
            RETURN v_consulta;
                        
        END;

    /*********************************    
     #TRANSACCION:  'FCT_prolec_CONT'
     #DESCRIPCION:    Conteo de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:46:03
    ***********************************/

    ELSIF (p_transaccion='FCT_prolec_CONT') THEN

        BEGIN
            --Sentencia de la consulta de conteo de registros
            v_consulta:='SELECT COUNT(id_proce_lectura)
                         FROM factur.tproce_lectura prolec
                         JOIN segu.tusuario usu1 ON usu1.id_usuario = prolec.id_usuario_reg
                         LEFT JOIN segu.tusuario usu2 ON usu2.id_usuario = prolec.id_usuario_mod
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
ALTER FUNCTION "factur"."ft_proce_lectura_sel"(integer, integer, character varying, character varying) OWNER TO postgres;
