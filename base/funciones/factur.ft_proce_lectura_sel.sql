-- DROP FUNCTION factur.ft_proce_lectura_sel(int4, int4, varchar, varchar);

CREATE OR REPLACE FUNCTION factur.ft_proce_lectura_sel(p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
 RETURNS character varying
 LANGUAGE plpgsql
AS $function$
DECLARE
	v_consulta    	varchar;
	v_parametros  	record;
	v_nombre_funcion text;
	v_resp          varchar;
BEGIN

	v_nombre_funcion = 'factur.ft_proce_lectura_sel';
    v_parametros = pxp.f_get_record(p_tabla);

	/*********************************    
 	#TRANSACCION:  'FCT_prolec_SEL'
 	#DESCRIPCION:	Consulta de datos de tproce_lectura
 	***********************************/

	if(p_transaccion='FCT_prolec_SEL')then
    	begin
    		v_consulta:='select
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
					from factur.tproce_lectura prolec
					inner join segu.tusuario usu1 on usu1.id_usuario = prolec.id_usuario_reg
					left join segu.tusuario usu2 on usu2.id_usuario = prolec.id_usuario_mod
					where ';
			
			v_consulta:=v_consulta||v_parametros.filtro;
			v_consulta:=v_consulta||' order by ' ||v_parametros.ordenacion|| ' ' ||v_parametros.dir_ordenacion|| ' limit ' ||v_parametros.cantidad|| ' offset ' ||v_parametros.puntero;

			return v_consulta;
		end;

	/*********************************    
 	#TRANSACCION:  'FCT_prolec_CONT'
 	#DESCRIPCION:	Conteo de registros de tproce_lectura
 	***********************************/

	elsif(p_transaccion='FCT_prolec_CONT')then

		begin
			v_consulta:='select count(id_proce_lectura)
					from factur.tproce_lectura prolec
					inner join segu.tusuario usu1 on usu1.id_usuario = prolec.id_usuario_reg
					left join segu.tusuario usu2 on usu2.id_usuario = prolec.id_usuario_mod
					where ';
			
			v_consulta:=v_consulta||v_parametros.filtro;
			return v_consulta;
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
