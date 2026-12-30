CREATE OR REPLACE FUNCTION "factur"."ft_clie_tasa_ime" (    
                p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
RETURNS character varying AS
$BODY$

/**************************************************************************
 SISTEMA:        Sistema de facturacion
 FUNCION:         factur.ft_clie_tasa_ime
 DESCRIPCION:   Funcion que gestiona las operaciones basicas (inserciones, modificaciones, eliminaciones de la tabla 'factur.tclie_tasa'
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

    v_nro_requerimiento        INTEGER;
    v_parametros               RECORD;
    v_id_requerimiento         INTEGER;
    v_resp                     VARCHAR;
    v_nombre_funcion           TEXT;
    v_mensaje_error            TEXT;
    v_id_clie_tasa    INTEGER;
                
BEGIN

    v_nombre_funcion = 'factur.ft_clie_tasa_ime';
    v_parametros = pxp.f_get_record(p_tabla);

    /*********************************    
     #TRANSACCION:  'FCT_clitas_INS'
     #DESCRIPCION:    Insercion de registros
     #AUTOR:        admin    
     #FECHA:        25-07-2026 20:47:35
    ***********************************/

    IF (p_transaccion='FCT_clitas_INS') THEN
                    
        BEGIN
            --Sentencia de la insercion
            INSERT INTO factur.tclie_tasa(
            estado_reg,
            id_cliente,
            id_tasa,
            sw_aplica,
            id_usuario_reg,
            fecha_reg,
            id_usuario_ai,
            usuario_ai,
            id_usuario_mod,
            fecha_mod
              ) VALUES (
            'activo',
            v_parametros.id_cliente,
            v_parametros.id_tasa,
            v_parametros.sw_aplica,
            p_id_usuario,
            now(),
            v_parametros._id_usuario_ai,
            v_parametros._nombre_usuario_ai,
            null,
            null            
            ) RETURNING id_clie_tasa into v_id_clie_tasa;
            
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Cliente Tasa almacenado(a) con exito (id_clie_tasa'||v_id_clie_tasa||')'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_clie_tasa',v_id_clie_tasa::varchar);

            --Devuelve la respuesta
            RETURN v_resp;

        END;

    /*********************************    
     #TRANSACCION:  'FCT_clitas_MOD'
     #DESCRIPCION:    Modificacion de registros
     #AUTOR:        admin    
     #FECHA:        25-07-2026 20:47:35
    ***********************************/

    ELSIF (p_transaccion='FCT_clitas_MOD') THEN

        BEGIN
            --Sentencia de la modificacion
            UPDATE factur.tclie_tasa SET
            id_cliente = v_parametros.id_cliente,
            id_tasa = v_parametros.id_tasa,
            sw_aplica = v_parametros.sw_aplica,
            id_usuario_mod = p_id_usuario,
            fecha_mod = now(),
            id_usuario_ai = v_parametros._id_usuario_ai,
            usuario_ai = v_parametros._nombre_usuario_ai
            WHERE id_clie_tasa=v_parametros.id_clie_tasa;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Cliente Tasa modificado(a)'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_clie_tasa',v_parametros.id_clie_tasa::varchar);
               
            --Devuelve la respuesta
            RETURN v_resp;
            
        END;

    /*********************************    
     #TRANSACCION:  'FCT_clitas_ELI'
     #DESCRIPCION:    Eliminacion de registros
     #AUTOR:        admin    
     #FECHA:        25-07-2026 20:47:35
    ***********************************/

    ELSIF (p_transaccion='FCT_clitas_ELI') THEN

        BEGIN
            --Sentencia de la eliminacion
            DELETE FROM factur.tclie_tasa
            WHERE id_clie_tasa=v_parametros.id_clie_tasa;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Cliente Tasa eliminado(a)'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_clie_tasa',v_parametros.id_clie_tasa::varchar);
              
            --Devuelve la respuesta
            RETURN v_resp;

        END;
         
    ELSE
     
        RAISE EXCEPTION 'Transaccion inexistente: %',p_transaccion;

    END IF;

EXCEPTION
                
    WHEN OTHERS THEN
        v_resp='';
        v_resp = pxp.f_agrega_clave(v_resp,'mensaje',SQLERRM);
        v_resp = pxp.f_agrega_clave(v_resp,'codigo_error',SQLSTATE);
        v_resp = pxp.f_agrega_clave(v_resp,'procedimientos',v_nombre_funcion);
        raise exception '%',v_resp;
                        
END;
$BODY$
LANGUAGE 'plpgsql' VOLATILE
COST 100;
ALTER FUNCTION "factur"."ft_clie_tasa_ime"(integer, integer, character varying, character varying) OWNER TO postgres;
