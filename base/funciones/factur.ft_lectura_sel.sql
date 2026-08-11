-- DROP FUNCTION factur.ft_lectura_sel(int4, int4, varchar, varchar);

CREATE OR REPLACE FUNCTION factur.ft_lectura_sel(p_administrador integer, p_id_usuario integer, p_tabla character varying, p_transaccion character varying)
 RETURNS character varying
 LANGUAGE plpgsql
AS $function$
/**************************************************************************
 SISTEMA:		Sistema de Lecturacion y Facturacion
 FUNCION: 		factur.ft_lectura_sel
 DESCRIPCION:   Funcion que devuelve conjuntos de registros de las consultas relacionadas con la tabla 'factur.tlectura'
 AUTOR: 		 (admin)
 FECHA:	        28-07-2026
 COMENTARIOS:	
***************************************************************************
 HISTORIAL DE MODIFICACIONES:
#ISSUE				FECHA				AUTOR				DESCRIPCION
 #0				28-07-2026								Funcion que devuelve conjuntos de registros de las consultas relacionadas con la tabla 'factur.tlectura'	
 ***************************************************************************/

DECLARE

	v_consulta    		varchar;
	v_parametros  		record;
	v_nombre_funcion   	text;
	v_resp				varchar;
			    
BEGIN

	v_nombre_funcion = 'factur.ft_lectura_sel';
    v_parametros = pxp.f_get_record(p_tabla);

	/*********************************    
 	#TRANSACCION:  'FACTUR_LEC_SEL'
 	#DESCRIPCION:	Consulta de datos de tlectura
 	#AUTOR:		admin	
 	#FECHA:		28-07-2026
	***********************************/

	if(p_transaccion='FACTUR_LEC_SEL')then
     				
    	begin
    		--Sentencia de la consulta
			v_consulta:='select
						lec.id_lectura,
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
						lec.estado_reg,
						lec.id_usuario_reg,
						lec.fecha_reg,
						lec.id_usuario_ai,
						lec.usuario_ai,
						lec.id_usuario_mod,
						lec.fecha_mod,
						usu1.cuenta as usr_reg,
						usu2.cuenta as usr_mod	
						from factur.tlectura lec
						inner join segu.tusuario usu1 on usu1.id_usuario = lec.id_usuario_reg
						left join segu.tusuario usu2 on usu2.id_usuario = lec.id_usuario_mod
				        where ';
			
			--Definicion de la respuesta
			v_consulta:=v_consulta||v_parametros.filtro;
			v_consulta:=v_consulta||' order by ' ||v_parametros.ordenacion|| ' ' || v_parametros.dir_ordenacion || ' limit ' || v_parametros.cantidad || ' offset ' || v_parametros.puntero;

			--Devuelve la respuesta
			return v_consulta;
						
		end;

	/*********************************    
 	#TRANSACCION:  'FACTUR_LEC_CONT'
 	#DESCRIPCION:	Conteo de registros de tlectura
 	#AUTOR:		admin	
 	#FECHA:		28-07-2026
	***********************************/

	elsif(p_transaccion='FACTUR_LEC_CONT')then

		begin
			--Sentencia de la consulta de conteo de registros
			v_consulta:='select count(id_lectura)
					    from factur.tlectura lec
					    inner join segu.tusuario usu1 on usu1.id_usuario = lec.id_usuario_reg
						left join segu.tusuario usu2 on usu2.id_usuario = lec.id_usuario_mod
					    where ';
			
			--Definicion de la respuesta		    
			v_consulta:=v_consulta||v_parametros.filtro;

			--Devuelve la respuesta
			return v_consulta;

		end;
					
	else
					     
		raise exception 'Transaccion inexistente';
					         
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
