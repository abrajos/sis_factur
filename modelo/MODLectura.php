<?php
/****************************************************************************************
*@package pXP
*@file gen-MODLectura.php
*@author  (admin)
*@date 28-07-2026 03:45:55
*@description Clase que envia los parametros requeridos a la Base de datos para la ejecucion de las funciones, y que recibe la respuesta del resultado de la ejecucion de las mismas

 HISTORIAL DE MODIFICACIONES:
 #ISSUE                FECHA                AUTOR                DESCRIPCION
  #0                28-07-2026 03:45:55    admin             Creacion    
  #
*****************************************************************************************/

class MODLectura extends MODbase{
    
    function __construct(CTParametro $pParam){
        parent::__construct($pParam);
    }
            
    function listarLectura(){
        //Definicion de variables para ejecucion del procedimientp
        $this->procedimiento='factur.ft_lectura_sel';
        $this->transaccion='FCT_lec_SEL';
        $this->tipo_procedimiento='SEL';//tipo de transaccion
                
        //Definicion de la lista del resultado del query
		$this->captura('id_lectura','int4');
		$this->captura('estado_reg','varchar');
		$this->captura('id_cliente','int4');
		$this->captura('periodo_lec','int4');
		$this->captura('gestion_lec','int4');
		$this->captura('nro_cuenta','int4');
		$this->captura('fecha_anterior','date');
		$this->captura('fecha_actual','date');
		$this->captura('lectura_anterior','int4');
		$this->captura('lectura_actual','int4');
		$this->captura('lecant_kwh','int4');
		$this->captura('lecant_kvar','int4');
		$this->captura('lectura_kwh','int4');
		$this->captura('lectura_kvar','int4');
		$this->captura('lectura_kw','int4');
		$this->captura('consumo_cambio','numeric');
		$this->captura('consumo_peri','numeric');
		$this->captura('consumo_val','int4');
		$this->captura('conexion_val','int4');
		$this->captura('reconex_val','int4');
		$this->captura('potencia_val','int4');
		$this->captura('importe_dev','int4');
		$this->captura('saldo_imp_dev','int4');
		$this->captura('importe_total','int4');
		$this->captura('fecha_vence','date');
		$this->captura('fecha_proxmed','date');
		$this->captura('fecha_proxemi','date');
		$this->captura('consumo_total','numeric');
		$this->captura('promedio_val','int4');
		$this->captura('ultima_lectura','int4');
		$this->captura('cantidad_periodo','int4');
		$this->captura('saldo_credito','int4');
		$this->captura('credito_pagado','int4');
		$this->captura('tipo_lectura','numeric');
		$this->captura('periodo_corte','int4');
		$this->captura('importe_interes','int4');
		$this->captura('consumo_anterior','int4');
		$this->captura('potencia_contratada','int4');
		$this->captura('factor_potencia','int4');
		$this->captura('nro_digitos','int4');
		$this->captura('nrodig_kwh','int4');
		$this->captura('nrodig_kvar','int4');
		$this->captura('multi_kwh','int4');
		$this->captura('multi_kvar','int4');
		$this->captura('multi_kw','int4');
		$this->captura('consumo_dev','int4');
		$this->captura('id_categoria','int4');
		$this->captura('cod_ubica','varchar');
		$this->captura('cambio_kvar','int4');
		$this->captura('sw_potencia_maxima','varchar');
		$this->captura('id_lectura_fk','int4');
		$this->captura('sw_debito_fiscal','varchar');
		$this->captura('restitucion','numeric');
		$this->captura('desc_restitucion','varchar');
		$this->captura('importe_dev_ap','numeric');
		$this->captura('saldo_imp_dev_ap','numeric');
		$this->captura('id_usuario_reg','int4');
		$this->captura('fecha_reg','timestamp');
		$this->captura('id_usuario_ai','int4');
		$this->captura('usuario_ai','varchar');
		$this->captura('id_usuario_mod','int4');
		$this->captura('fecha_mod','timestamp');
		$this->captura('usr_reg','varchar');
        $this->captura('usr_mod','varchar');
        
        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();
        
        //Devuelve la respuesta
        return $this->respuesta;
    }
            
    function insertarLectura(){
        //Definicion de variables para ejecucion del procedimiento
        $this->procedimiento='factur.ft_lectura_ime';
        $this->transaccion='FCT_lec_INS';
        $this->tipo_procedimiento='IME';
                
        //Define los parametros para la funcion
		$this->setParametro('estado_reg','estado_reg','varchar');
		$this->setParametro('id_cliente','id_cliente','int4');
		$this->setParametro('periodo_lec','periodo_lec','int4');
		$this->setParametro('gestion_lec','gestion_lec','int4');
		$this->setParametro('nro_cuenta','nro_cuenta','int4');
		$this->setParametro('fecha_anterior','fecha_anterior','date');
		$this->setParametro('fecha_actual','fecha_actual','date');
		$this->setParametro('lectura_anterior','lectura_anterior','int4');
		$this->setParametro('lectura_actual','lectura_actual','int4');
		$this->setParametro('lecant_kwh','lecant_kwh','int4');
		$this->setParametro('lecant_kvar','lecant_kvar','int4');
		$this->setParametro('lectura_kwh','lectura_kwh','int4');
		$this->setParametro('lectura_kvar','lectura_kvar','int4');
		$this->setParametro('lectura_kw','lectura_kw','int4');
		$this->setParametro('consumo_cambio','consumo_cambio','numeric');
		$this->setParametro('consumo_peri','consumo_peri','numeric');
		$this->setParametro('consumo_val','consumo_val','int4');
		$this->setParametro('conexion_val','conexion_val','int4');
		$this->setParametro('reconex_val','reconex_val','int4');
		$this->setParametro('potencia_val','potencia_val','int4');
		$this->setParametro('importe_dev','importe_dev','int4');
		$this->setParametro('saldo_imp_dev','saldo_imp_dev','int4');
		$this->setParametro('importe_total','importe_total','int4');
		$this->setParametro('fecha_vence','fecha_vence','date');
		$this->setParametro('fecha_proxmed','fecha_proxmed','date');
		$this->setParametro('fecha_proxemi','fecha_proxemi','date');
		$this->setParametro('consumo_total','consumo_total','numeric');
		$this->setParametro('promedio_val','promedio_val','int4');
		$this->setParametro('ultima_lectura','ultima_lectura','int4');
		$this->setParametro('cantidad_periodo','cantidad_periodo','int4');
		$this->setParametro('saldo_credito','saldo_credito','int4');
		$this->setParametro('credito_pagado','credito_pagado','int4');
		$this->setParametro('tipo_lectura','tipo_lectura','numeric');
		$this->setParametro('periodo_corte','periodo_corte','int4');
		$this->setParametro('importe_interes','importe_interes','int4');
		$this->setParametro('consumo_anterior','consumo_anterior','int4');
		$this->setParametro('potencia_contratada','potencia_contratada','int4');
		$this->setParametro('factor_potencia','factor_potencia','int4');
		$this->setParametro('nro_digitos','nro_digitos','int4');
		$this->setParametro('nrodig_kwh','nrodig_kwh','int4');
		$this->setParametro('nrodig_kvar','nrodig_kvar','int4');
		$this->setParametro('multi_kwh','multi_kwh','int4');
		$this->setParametro('multi_kvar','multi_kvar','int4');
		$this->setParametro('multi_kw','multi_kw','int4');
		$this->setParametro('consumo_dev','consumo_dev','int4');
		$this->setParametro('id_categoria','id_categoria','int4');
		$this->setParametro('cod_ubica','cod_ubica','varchar');
		$this->setParametro('cambio_kvar','cambio_kvar','int4');
		$this->setParametro('sw_potencia_maxima','sw_potencia_maxima','varchar');
		$this->setParametro('id_lectura_fk','id_lectura_fk','int4');
		$this->setParametro('sw_debito_fiscal','sw_debito_fiscal','varchar');
		$this->setParametro('restitucion','restitucion','numeric');
		$this->setParametro('desc_restitucion','desc_restitucion','varchar');
		$this->setParametro('importe_dev_ap','importe_dev_ap','numeric');
		$this->setParametro('saldo_imp_dev_ap','saldo_imp_dev_ap','numeric');

        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();

        //Devuelve la respuesta
        return $this->respuesta;
    }
            
    function modificarLectura(){
        //Definicion de variables para ejecucion del procedimiento
        $this->procedimiento='factur.ft_lectura_ime';
        $this->transaccion='FCT_lec_MOD';
        $this->tipo_procedimiento='IME';
                
        //Define los parametros para la funcion
		$this->setParametro('id_lectura','id_lectura','int4');
		$this->setParametro('estado_reg','estado_reg','varchar');
		$this->setParametro('id_cliente','id_cliente','int4');
		$this->setParametro('periodo_lec','periodo_lec','int4');
		$this->setParametro('gestion_lec','gestion_lec','int4');
		$this->setParametro('nro_cuenta','nro_cuenta','int4');
		$this->setParametro('fecha_anterior','fecha_anterior','date');
		$this->setParametro('fecha_actual','fecha_actual','date');
		$this->setParametro('lectura_anterior','lectura_anterior','int4');
		$this->setParametro('lectura_actual','lectura_actual','int4');
		$this->setParametro('lecant_kwh','lecant_kwh','int4');
		$this->setParametro('lecant_kvar','lecant_kvar','int4');
		$this->setParametro('lectura_kwh','lectura_kwh','int4');
		$this->setParametro('lectura_kvar','lectura_kvar','int4');
		$this->setParametro('lectura_kw','lectura_kw','int4');
		$this->setParametro('consumo_cambio','consumo_cambio','numeric');
		$this->setParametro('consumo_peri','consumo_peri','numeric');
		$this->setParametro('consumo_val','consumo_val','int4');
		$this->setParametro('conexion_val','conexion_val','int4');
		$this->setParametro('reconex_val','reconex_val','int4');
		$this->setParametro('potencia_val','potencia_val','int4');
		$this->setParametro('importe_dev','importe_dev','int4');
		$this->setParametro('saldo_imp_dev','saldo_imp_dev','int4');
		$this->setParametro('importe_total','importe_total','int4');
		$this->setParametro('fecha_vence','fecha_vence','date');
		$this->setParametro('fecha_proxmed','fecha_proxmed','date');
		$this->setParametro('fecha_proxemi','fecha_proxemi','date');
		$this->setParametro('consumo_total','consumo_total','numeric');
		$this->setParametro('promedio_val','promedio_val','int4');
		$this->setParametro('ultima_lectura','ultima_lectura','int4');
		$this->setParametro('cantidad_periodo','cantidad_periodo','int4');
		$this->setParametro('saldo_credito','saldo_credito','int4');
		$this->setParametro('credito_pagado','credito_pagado','int4');
		$this->setParametro('tipo_lectura','tipo_lectura','numeric');
		$this->setParametro('periodo_corte','periodo_corte','int4');
		$this->setParametro('importe_interes','importe_interes','int4');
		$this->setParametro('consumo_anterior','consumo_anterior','int4');
		$this->setParametro('potencia_contratada','potencia_contratada','int4');
		$this->setParametro('factor_potencia','factor_potencia','int4');
		$this->setParametro('nro_digitos','nro_digitos','int4');
		$this->setParametro('nrodig_kwh','nrodig_kwh','int4');
		$this->setParametro('nrodig_kvar','nrodig_kvar','int4');
		$this->setParametro('multi_kwh','multi_kwh','int4');
		$this->setParametro('multi_kvar','multi_kvar','int4');
		$this->setParametro('multi_kw','multi_kw','int4');
		$this->setParametro('consumo_dev','consumo_dev','int4');
		$this->setParametro('id_categoria','id_categoria','int4');
		$this->setParametro('cod_ubica','cod_ubica','varchar');
		$this->setParametro('cambio_kvar','cambio_kvar','int4');
		$this->setParametro('sw_potencia_maxima','sw_potencia_maxima','varchar');
		$this->setParametro('id_lectura_fk','id_lectura_fk','int4');
		$this->setParametro('sw_debito_fiscal','sw_debito_fiscal','varchar');
		$this->setParametro('restitucion','restitucion','numeric');
		$this->setParametro('desc_restitucion','desc_restitucion','varchar');
		$this->setParametro('importe_dev_ap','importe_dev_ap','numeric');
		$this->setParametro('saldo_imp_dev_ap','saldo_imp_dev_ap','numeric');

        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();

        //Devuelve la respuesta
        return $this->respuesta;
    }
            
    function eliminarLectura(){
        //Definicion de variables para ejecucion del procedimiento
        $this->procedimiento='factur.ft_lectura_ime';
        $this->transaccion='FCT_lec_ELI';
        $this->tipo_procedimiento='IME';
                
        //Define los parametros para la funcion
		$this->setParametro('id_lectura','id_lectura','int4');

        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();

        //Devuelve la respuesta
        return $this->respuesta;
    }
            
}
?>