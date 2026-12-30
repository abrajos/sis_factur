CREATE OR REPLACE FUNCTION "factur"."ft_clie_tasa_sel"(    
                p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
RETURNS character varying AS
$BODY$
/**************************************************************************
 SISTEMA:        Sistema de facturacion
 FUNCION:         factur.ft_clie_tasa_sel
 DESCRIPCION:   Funcion que devuelve conjuntos de registros de las consultas relacionadas con la tabla 'factur.tclie_tasa'
 AUTOR:          (admin)
 FECHA:            25-07-2026 20:47:35
 COMENTARIOS:    
***************************************************************************
 HISTORIAL DE MODIFICACIONES:
#ISSUE                FECHA                AUTOR                DESCRIPCION
 #0                25-07-2026 20:47:35    admin             Creacion    
 #
 ***************************************************************************/

DECLARE

    v_consulta            VARCHAR;
    v_parametros          RECORD;
    v_nombre_funcion      TEXT;
    v_resp                VARCHAR;
                
BEGIN

    v_nombre_funcion = 'factur.ft_clie_tasa_sel';
    v_parametros = pxp.f_get_record(p_tabla);

    /*********************************    
     #TRANSACCION:  'FCT_clitas_SEL'
     #DESCRIPCION:    Consulta de datos
     #AUTOR:        admin    
     #FECHA:        25-07-2026 20:47:35
    ***********************************/

    IF (p_transaccion='FCT_clitas_SEL') THEN
                     
        BEGIN
            --Sentencia de la consulta
            v_consulta:='SELECT
                        clitas.id_clie_tasa,
                        clitas.estado_reg,
                        clitas.id_cliente,
                        clitas.id_tasa,
                        clitas.sw_aplica,
                        clitas.id_usuario_reg,
                        clitas.fecha_reg,
                        clitas.id_usuario_ai,
                        clitas.usuario_ai,
                        clitas.id_usuario_mod,
                        clitas.fecha_mod,
                        usu1.cuenta as usr_reg,
                        usu2.cuenta as usr_mod    
                        FROM factur.tclie_tasa clitas
                        JOIN segu.tusuario usu1 ON usu1.id_usuario = clitas.id_usuario_reg
                        LEFT JOIN segu.tusuario usu2 ON usu2.id_usuario = clitas.id_usuario_mod
                        WHERE  ';
            
            --Definicion de la respuesta
            v_consulta:=v_consulta||v_parametros.filtro;
            v_consulta:=v_consulta||' order by ' ||v_parametros.ordenacion|| ' ' || v_parametros.dir_ordenacion || ' limit ' || v_parametros.cantidad || ' offset ' || v_parametros.puntero;

            --Devuelve la respuesta
            RETURN v_consulta;
                        
        END;

    /*********************************    
     #TRANSACCION:  'FCT_clitas_CONT'
     #DESCRIPCION:    Conteo de registros
     #AUTOR:        admin    
     #FECHA:        25-07-2026 20:47:35
    ***********************************/

    ELSIF (p_transaccion='FCT_clitas_CONT') THEN

        BEGIN
            --Sentencia de la consulta de conteo de registros
            v_consulta:='SELECT COUNT(id_clie_tasa)
                         FROM factur.tclie_tasa clitas
                         JOIN segu.tusuario usu1 ON usu1.id_usuario = clitas.id_usuario_reg
                         LEFT JOIN segu.tusuario usu2 ON usu2.id_usuario = clitas.id_usuario_mod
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
ALTER FUNCTION "factur"."ft_clie_tasa_sel"(integer, integer, character varying, character varying) OWNER TO postgres;
