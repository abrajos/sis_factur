CREATE OR REPLACE FUNCTION "factur"."ft_proce_lectura_ime" (    
                p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
RETURNS character varying AS
$BODY$

/**************************************************************************
 SISTEMA:        Sistema de facturacion
 FUNCION:         factur.ft_proce_lectura_ime
 DESCRIPCION:   Funcion que gestiona las operaciones basicas (inserciones, modificaciones, eliminaciones de la tabla 'factur.tproce_lectura'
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

    v_nro_requerimiento        INTEGER;
    v_parametros               RECORD;
    v_id_requerimiento         INTEGER;
    v_resp                     VARCHAR;
    v_nombre_funcion           TEXT;
    v_mensaje_error            TEXT;
    v_id_proce_lectura    INTEGER;
                
BEGIN

    v_nombre_funcion = 'factur.ft_proce_lectura_ime';
    v_parametros = pxp.f_get_record(p_tabla);

    /*********************************    
     #TRANSACCION:  'FCT_prolec_INS'
     #DESCRIPCION:    Insercion de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:46:03
    ***********************************/

    IF (p_transaccion='FCT_prolec_INS') THEN
                    
        BEGIN
            --Sentencia de la insercion
            INSERT INTO factur.tproce_lectura(
            estado_reg,
            id_lectura,
            id_categoria,
            nro_cuenta,
            codigo_ubica,
            clie_nombre,
            clie_direccion,
            nroserie_med,
            clie_nronit,
            clie_nomfac,
            desc_categoria,
            nro_digitos,
            fecha_anterior,
            fecha_actual,
            lectura_anterior,
            lectura_actual,
            lectura_segunda,
            lecant_kwh,
            lecant_kvar,
            lectura_kwh,
            lectura_kvar,
            lectura_kw,
            consumo_cambio,
            consumo_peri,
            consumo_total,
            consumo_val,
            conexion_val,
            reconex_val,
            potencia_val,
            importe_total,
            importe_dev,
            saldo_imp_dev,
            fecha_vence,
            fecha_proxmed,
            fecha_proxemi,
            id_ruta,
            id_ap_lectura,
            nrodig_kwh,
            nrodig_kvar,
            multi_kwh,
            multi_kvar,
            multi_kw,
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
            nro_cuenta_ant,
            consumo_promedio,
            consumo_dev,
            lec_realizada,
            mes_deuda,
            id_cliente,
            cambio_kvar,
            id_ruta_b,
            id_usuario_reg,
            fecha_reg,
            id_usuario_ai,
            usuario_ai,
            id_usuario_mod,
            fecha_mod
              ) VALUES (
            'activo',
            v_parametros.id_lectura,
            v_parametros.id_categoria,
            v_parametros.nro_cuenta,
            v_parametros.codigo_ubica,
            v_parametros.clie_nombre,
            v_parametros.clie_direccion,
            v_parametros.nroserie_med,
            v_parametros.clie_nronit,
            v_parametros.clie_nomfac,
            v_parametros.desc_categoria,
            v_parametros.nro_digitos,
            v_parametros.fecha_anterior,
            v_parametros.fecha_actual,
            v_parametros.lectura_anterior,
            v_parametros.lectura_actual,
            v_parametros.lectura_segunda,
            v_parametros.lecant_kwh,
            v_parametros.lecant_kvar,
            v_parametros.lectura_kwh,
            v_parametros.lectura_kvar,
            v_parametros.lectura_kw,
            v_parametros.consumo_cambio,
            v_parametros.consumo_peri,
            v_parametros.consumo_total,
            v_parametros.consumo_val,
            v_parametros.conexion_val,
            v_parametros.reconex_val,
            v_parametros.potencia_val,
            v_parametros.importe_total,
            v_parametros.importe_dev,
            v_parametros.saldo_imp_dev,
            v_parametros.fecha_vence,
            v_parametros.fecha_proxmed,
            v_parametros.fecha_proxemi,
            v_parametros.id_ruta,
            v_parametros.id_ap_lectura,
            v_parametros.nrodig_kwh,
            v_parametros.nrodig_kvar,
            v_parametros.multi_kwh,
            v_parametros.multi_kvar,
            v_parametros.multi_kw,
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
            v_parametros.nro_cuenta_ant,
            v_parametros.consumo_promedio,
            v_parametros.consumo_dev,
            v_parametros.lec_realizada,
            v_parametros.mes_deuda,
            v_parametros.id_cliente,
            v_parametros.cambio_kvar,
            v_parametros.id_ruta_b,
            p_id_usuario,
            now(),
            v_parametros._id_usuario_ai,
            v_parametros._nombre_usuario_ai,
            null,
            null            
            ) RETURNING id_proce_lectura into v_id_proce_lectura;
            
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Proce Lectura almacenado(a) con exito (id_proce_lectura'||v_id_proce_lectura||')'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_proce_lectura',v_id_proce_lectura::varchar);

            --Devuelve la respuesta
            RETURN v_resp;

        END;

    /*********************************    
     #TRANSACCION:  'FCT_prolec_MOD'
     #DESCRIPCION:    Modificacion de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:46:03
    ***********************************/

    ELSIF (p_transaccion='FCT_prolec_MOD') THEN

        BEGIN
            --Sentencia de la modificacion
            UPDATE factur.tproce_lectura SET
            id_lectura = v_parametros.id_lectura,
            id_categoria = v_parametros.id_categoria,
            nro_cuenta = v_parametros.nro_cuenta,
            codigo_ubica = v_parametros.codigo_ubica,
            clie_nombre = v_parametros.clie_nombre,
            clie_direccion = v_parametros.clie_direccion,
            nroserie_med = v_parametros.nroserie_med,
            clie_nronit = v_parametros.clie_nronit,
            clie_nomfac = v_parametros.clie_nomfac,
            desc_categoria = v_parametros.desc_categoria,
            nro_digitos = v_parametros.nro_digitos,
            fecha_anterior = v_parametros.fecha_anterior,
            fecha_actual = v_parametros.fecha_actual,
            lectura_anterior = v_parametros.lectura_anterior,
            lectura_actual = v_parametros.lectura_actual,
            lectura_segunda = v_parametros.lectura_segunda,
            lecant_kwh = v_parametros.lecant_kwh,
            lecant_kvar = v_parametros.lecant_kvar,
            lectura_kwh = v_parametros.lectura_kwh,
            lectura_kvar = v_parametros.lectura_kvar,
            lectura_kw = v_parametros.lectura_kw,
            consumo_cambio = v_parametros.consumo_cambio,
            consumo_peri = v_parametros.consumo_peri,
            consumo_total = v_parametros.consumo_total,
            consumo_val = v_parametros.consumo_val,
            conexion_val = v_parametros.conexion_val,
            reconex_val = v_parametros.reconex_val,
            potencia_val = v_parametros.potencia_val,
            importe_total = v_parametros.importe_total,
            importe_dev = v_parametros.importe_dev,
            saldo_imp_dev = v_parametros.saldo_imp_dev,
            fecha_vence = v_parametros.fecha_vence,
            fecha_proxmed = v_parametros.fecha_proxmed,
            fecha_proxemi = v_parametros.fecha_proxemi,
            id_ruta = v_parametros.id_ruta,
            id_ap_lectura = v_parametros.id_ap_lectura,
            nrodig_kwh = v_parametros.nrodig_kwh,
            nrodig_kvar = v_parametros.nrodig_kvar,
            multi_kwh = v_parametros.multi_kwh,
            multi_kvar = v_parametros.multi_kvar,
            multi_kw = v_parametros.multi_kw,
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
            nro_cuenta_ant = v_parametros.nro_cuenta_ant,
            consumo_promedio = v_parametros.consumo_promedio,
            consumo_dev = v_parametros.consumo_dev,
            lec_realizada = v_parametros.lec_realizada,
            mes_deuda = v_parametros.mes_deuda,
            id_cliente = v_parametros.id_cliente,
            cambio_kvar = v_parametros.cambio_kvar,
            id_ruta_b = v_parametros.id_ruta_b,
            id_usuario_mod = p_id_usuario,
            fecha_mod = now(),
            id_usuario_ai = v_parametros._id_usuario_ai,
            usuario_ai = v_parametros._nombre_usuario_ai
            WHERE id_proce_lectura=v_parametros.id_proce_lectura;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Proce Lectura modificado(a)'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_proce_lectura',v_parametros.id_proce_lectura::varchar);
               
            --Devuelve la respuesta
            RETURN v_resp;
            
        END;

    /*********************************    
     #TRANSACCION:  'FCT_prolec_ELI'
     #DESCRIPCION:    Eliminacion de registros
     #AUTOR:        admin    
     #FECHA:        28-07-2026 03:46:03
    ***********************************/

    ELSIF (p_transaccion='FCT_prolec_ELI') THEN

        BEGIN
            --Sentencia de la eliminacion
            DELETE FROM factur.tproce_lectura
            WHERE id_proce_lectura=v_parametros.id_proce_lectura;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Proce Lectura eliminado(a)'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_proce_lectura',v_parametros.id_proce_lectura::varchar);
              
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
ALTER FUNCTION "factur"."ft_proce_lectura_ime"(integer, integer, character varying, character varying) OWNER TO postgres;
