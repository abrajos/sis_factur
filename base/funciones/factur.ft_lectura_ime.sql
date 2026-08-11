-- DROP FUNCTION factur.ft_lectura_ime(int4, int4, varchar, varchar);

CREATE OR REPLACE FUNCTION factur.ft_lectura_ime(p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
 RETURNS character varying
 LANGUAGE plpgsql
AS $function$

/**************************************************************************
 SISTEMA:		Sistema de Lecturacion y Facturacion
 FUNCION: 		factur.ft_lectura_ime
 DESCRIPCION:   Funcion que gestiona las operaciones basicas (inserciones, modificaciones, eliminaciones) de la tabla 'factur.tlectura'
 AUTOR: 		 (admin)
 FECHA:	        28-07-2026
 COMENTARIOS:	
***************************************************************************
 HISTORIAL DE MODIFICACIONES:
#ISSUE				FECHA				AUTOR				DESCRIPCION
 #0				28-07-2026								Funcion que gestiona inserciones, modificaciones y eliminaciones de 'factur.tlectura'	
 ***************************************************************************/

DECLARE

	v_nro_requerimiento    	integer;
	v_parametros           	record;
	v_id_requerimiento     	integer;
	v_resp		            varchar;
	v_nombre_funcion        text;
	v_mensaje_error         text;
	v_id_lectura			integer;
			    
BEGIN

    v_nombre_funcion = 'factur.ft_lectura_ime';
    v_parametros = pxp.f_get_record(p_tabla);

	/*********************************    
 	#TRANSACCION:  'FACTUR_LEC_INS'
 	#DESCRIPCION:	Insercion de registros en tlectura
 	#AUTOR:		admin	
 	#FECHA:		28-07-2026
	***********************************/

	if(p_transaccion='FACTUR_LEC_INS')then
					
        begin
        	--Sentencia de la insercion
        	insert into factur.tlectura(
				id_cliente,
				periodo_lec,
				gestion_lec,
				nro_cuenta,
				fecha_anterior,
				fecha_actual,
				lectura_anterior,
				lectura_actual,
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
				estado_reg,
				id_usuario_ai,
				id_usuario_reg,
				fecha_reg,
				usuario_ai,
				fecha_mod,
				id_usuario_mod
          	) values (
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
				coalesce(v_parametros.lectura_kvar, 0),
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
				coalesce(v_parametros.sw_debito_fiscal, 'no'),
				v_parametros.restitucion,
				v_parametros.desc_restitucion,
				coalesce(v_parametros.importe_dev_ap, 0),
				coalesce(v_parametros.saldo_imp_dev_ap, 0),
				'activo',
				v_parametros._id_usuario_ai,
				p_id_usuario,
				now(),
				v_parametros._nombre_usuario_ai,
				null,
				null
			) RETURNING id_lectura into v_id_lectura;
			
			--Definicion de la respuesta
			v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Lectura almacenada con exito (id_lectura '||v_id_lectura||')'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_lectura',v_id_lectura::varchar);

            --Devuelve la respuesta
            return v_resp;

		end;

	/*********************************    
 	#TRANSACCION:  'FACTUR_LEC_MOD'
 	#DESCRIPCION:	Modificacion de registros en tlectura
 	#AUTOR:		admin	
 	#FECHA:		28-07-2026
	***********************************/

	elsif(p_transaccion='FACTUR_LEC_MOD')then

		begin
			--Sentencia de la modificacion
			update factur.tlectura set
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
				fecha_mod = now(),
				id_usuario_mod = p_id_usuario,
				id_usuario_ai = v_parametros._id_usuario_ai,
				usuario_ai = v_parametros._nombre_usuario_ai
			where id_lectura = v_parametros.id_lectura;
               
			--Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Lectura modificada con exito'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_lectura',v_parametros.id_lectura::varchar);
               
            --Devuelve la respuesta
            return v_resp;
            
		end;

	/*********************************    
 	#TRANSACCION:  'FACTUR_LEC_ELI'
 	#DESCRIPCION:	Eliminacion de registros en tlectura
 	#AUTOR:		admin	
 	#FECHA:		28-07-2026
	***********************************/

	elsif(p_transaccion='FACTUR_LEC_ELI')then

		begin
			--Sentencia de la eliminacion
			delete from factur.tlectura
            where id_lectura = v_parametros.id_lectura;
               
            --Definicion de la respuesta
            v_resp = pxp.f_agrega_clave(v_resp,'mensaje','Lectura eliminada con exito'); 
            v_resp = pxp.f_agrega_clave(v_resp,'id_lectura',v_parametros.id_lectura::varchar);
              
            --Devuelve la respuesta
            return v_resp;

		end;

	else
     
    	raise exception 'Transaccion inexistente: %', p_transaccion;

	end if;

EXCEPTION
				
	WHEN OTHERS THEN
		v_resp='';
		v_resp = pxp.f_agrega_clave(v_resp,'mensaje',SQLERRM);
		v_resp = pxp.f_agrega_clave(v_resp,'codigo_error',SQLSTATE);
		v_resp = pxp.f_agrega_clave(v_resp,'procedimientos',v_nombre_funcion);
		raise exception '%',v_resp;
				        
END;
$function$
;
