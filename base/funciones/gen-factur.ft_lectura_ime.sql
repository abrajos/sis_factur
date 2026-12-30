CREATE OR REPLACE FUNCTION "factur"."ft_lectura_ime" (    
                p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
RETURNS character varying AS
$BODY$

/**************************************************************************
 SISTEMA:        Sistema de facturacion
 FUNCION:         factur.ft_lectura_ime
 DESCRIPCION:   Funcion que gestiona las operaciones basicas (inserciones, modificaciones, eliminaciones de la tabla 'factur.tlectura'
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

    v_nro_requerimiento        INTEGER;
    v_parametros               RECORD;
    v_id_requerimiento         INTEGER;
    v_resp                     VARCHAR;
    v_nombre_funcion           TEXT;
    v_mensaje_error            TEXT;
    v_id_lectura    INTEGER;
                
BEGIN

    v_nombre_funcion = 'factur.ft_lectura_ime';
    v_parametros = pxp.f_get_record(p_tabla);

    /*********************************    
     #TRANSACCION:  'FCT_lec_INS'
     #DESCRIPCION:    Insercion de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:45:55
    ***********************************/

    IF (p_transaccion='FCT_lec_INS') THEN
                    
        BEGIN
            --Sentencia de la insercion
            INSERT INTO factur.tlectura(
            estado_reg,
            id_cliente,
            periodo_lec,
            gestion_lec,
            nro_cuenta,
            fecha_anterior,
            fecha_actual,
            lectura_anterior,
            lectura_actual,
            lecant_kwh,
            lecant_kvar,
            lectura_kwh,
            lectura_kvar,
            lectura_kw,
            consumo_cambio,
            consumo_peri,
            consumo_val,
            conexion_val,
            reconex_val,
            potencia_val,
            importe_dev,
            saldo_imp_dev,
            importe_total,
            fecha_vence,
            fecha_proxmed,
            fecha_proxemi,
            consumo_total,
            promedio_val,
            ultima_lectura,
            cantidad_periodo,
            saldo_credito,
            credito_pagado,
            tipo_lectura,
            periodo_corte,
            importe_interes,
            consumo_anterior,
            potencia_contratada,
            factor_potencia,
            nro_digitos,
            nrodig_kwh,
            nrodig_kvar,
            multi_kwh,
            multi_kvar,
            multi_kw,
            consumo_dev,
            id_categoria,
            cod_ubica,
            cambio_kvar,
            sw_potencia_maxima,
            id_lectura_fk,
            sw_debito_fiscal,
            restitucion,
            desc_restitucion,
            importe_dev_ap,
            saldo_imp_dev_ap,
            id_usuario_reg,
            fecha_reg,
            id_usuario_ai,
            usuario_ai,
            id_usuario_mod,
            fecha_mod
              ) VALUES (
            'activo',
            v_parametros.id_cliente,
            v_parametros.periodo_lec,
            v_parametros.gestion_lec,
            v_parametros.nro_cuenta,
            v_parametros.fecha_anterior,
            v_parametros.fecha_actual,
            v_parametros.lectura_anterior,
            v_parametros.lectura_actual,
            v_parametros.lecant_kwh,
            v_parametros.lecant_kvar,
            v_parametros.lectura_kwh,
            v_parametros.lectura_kvar,
            v_parametros.lectura_kw,
            v_parametros.consumo_cambio,
            v_parametros.consumo_peri,
            v_parametros.consumo_val,
            v_parametros.conexion_val,
            v_parametros.reconex_val,
            v_parametros.potencia_val,
            v_parametros.importe_dev,
            v_parametros.saldo_imp_dev,
            v_parametros.importe_total,
            v_parametros.fecha_vence,
            v_parametros.fecha_proxmed,
            v_parametros.fecha_proxemi,
            v_parametros.consumo_total,
            v_parametros.promedio_val,
            v_parametros.ultima_lectura,
            v_parametros.cantidad_periodo,
            v_parametros.saldo_credito,
            v_parametros.credito_pagado,
            v_parametros.tipo_lectura,
            v_parametros.periodo_corte,
            v_parametros.importe_interes,
            v_parametros.consumo_anterior,
            v_parametros.potencia_contratada,
            v_parametros.factor_potencia,
            v_parametros.nro_digitos,
            v_parametros.nrodig_kwh,
            v_parametros.nrodig_kvar,
            v_parametros.multi_kwh,
            v_parametros.multi_kvar,
            v_parametros.multi_kw,
            v_parametros.consumo_dev,
            v_parametros.id_categoria,
            v_parametros.cod_ubica,
            v_parametros.cambio_kvar,
            v_parametros.sw_potencia_maxima,
            v_parametros.id_lectura_fk,
            v_parametros.sw_debito_fiscal,
            v_parametros.restitucion,
            v_parametros.desc_restitucion,
            v_parametros.importe_dev_ap,
            v_parametros.saldo_imp_dev_ap,
            p_id_usuario,
            now(),
            v_parametros._id_usuario_ai,
            v_parametros._nombre_usuario_ai,
            null,
            null            
            ) RETURNING id_lectura into v_id_lectura;
            
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Lectura almacenado(a) con exito (id_lectura'||v_id_lectura||')'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_lectura',v_id_lectura::varchar);

            --Devuelve la respuesta
            RETURN v_resp;

        END;

    /*********************************    
     #TRANSACCION:  'FCT_lec_MOD'
     #DESCRIPCION:    Modificacion de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:45:55
    ***********************************/

    ELSIF (p_transaccion='FCT_lec_MOD') THEN

        BEGIN
            --Sentencia de la modificacion
            UPDATE factur.tlectura SET
            id_cliente = v_parametros.id_cliente,
            periodo_lec = v_parametros.periodo_lec,
            gestion_lec = v_parametros.gestion_lec,
            nro_cuenta = v_parametros.nro_cuenta,
            fecha_anterior = v_parametros.fecha_anterior,
            fecha_actual = v_parametros.fecha_actual,
            lectura_anterior = v_parametros.lectura_anterior,
            lectura_actual = v_parametros.lectura_actual,
            lecant_kwh = v_parametros.lecant_kwh,
            lecant_kvar = v_parametros.lecant_kvar,
            lectura_kwh = v_parametros.lectura_kwh,
            lectura_kvar = v_parametros.lectura_kvar,
            lectura_kw = v_parametros.lectura_kw,
            consumo_cambio = v_parametros.consumo_cambio,
            consumo_peri = v_parametros.consumo_peri,
            consumo_val = v_parametros.consumo_val,
            conexion_val = v_parametros.conexion_val,
            reconex_val = v_parametros.reconex_val,
            potencia_val = v_parametros.potencia_val,
            importe_dev = v_parametros.importe_dev,
            saldo_imp_dev = v_parametros.saldo_imp_dev,
            importe_total = v_parametros.importe_total,
            fecha_vence = v_parametros.fecha_vence,
            fecha_proxmed = v_parametros.fecha_proxmed,
            fecha_proxemi = v_parametros.fecha_proxemi,
            consumo_total = v_parametros.consumo_total,
            promedio_val = v_parametros.promedio_val,
            ultima_lectura = v_parametros.ultima_lectura,
            cantidad_periodo = v_parametros.cantidad_periodo,
            saldo_credito = v_parametros.saldo_credito,
            credito_pagado = v_parametros.credito_pagado,
            tipo_lectura = v_parametros.tipo_lectura,
            periodo_corte = v_parametros.periodo_corte,
            importe_interes = v_parametros.importe_interes,
            consumo_anterior = v_parametros.consumo_anterior,
            potencia_contratada = v_parametros.potencia_contratada,
            factor_potencia = v_parametros.factor_potencia,
            nro_digitos = v_parametros.nro_digitos,
            nrodig_kwh = v_parametros.nrodig_kwh,
            nrodig_kvar = v_parametros.nrodig_kvar,
            multi_kwh = v_parametros.multi_kwh,
            multi_kvar = v_parametros.multi_kvar,
            multi_kw = v_parametros.multi_kw,
            consumo_dev = v_parametros.consumo_dev,
            id_categoria = v_parametros.id_categoria,
            cod_ubica = v_parametros.cod_ubica,
            cambio_kvar = v_parametros.cambio_kvar,
            sw_potencia_maxima = v_parametros.sw_potencia_maxima,
            id_lectura_fk = v_parametros.id_lectura_fk,
            sw_debito_fiscal = v_parametros.sw_debito_fiscal,
            restitucion = v_parametros.restitucion,
            desc_restitucion = v_parametros.desc_restitucion,
            importe_dev_ap = v_parametros.importe_dev_ap,
            saldo_imp_dev_ap = v_parametros.saldo_imp_dev_ap,
            id_usuario_mod = p_id_usuario,
            fecha_mod = now(),
            id_usuario_ai = v_parametros._id_usuario_ai,
            usuario_ai = v_parametros._nombre_usuario_ai
            WHERE id_lectura=v_parametros.id_lectura;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Lectura modificado(a)'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_lectura',v_parametros.id_lectura::varchar);
               
            --Devuelve la respuesta
            RETURN v_resp;
            
        END;

    /*********************************    
     #TRANSACCION:  'FCT_lec_ELI'
     #DESCRIPCION:    Eliminacion de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:45:55
    ***********************************/

    ELSIF (p_transaccion='FCT_lec_ELI') THEN

        BEGIN
            --Sentencia de la eliminacion
            DELETE FROM factur.tlectura
            WHERE id_lectura=v_parametros.id_lectura;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Lectura eliminado(a)'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_lectura',v_parametros.id_lectura::varchar);
              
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
ALTER FUNCTION "factur"."ft_lectura_ime"(integer, integer, character varying, character varying) OWNER TO postgres;
