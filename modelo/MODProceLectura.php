<?php
/****************************************************************************************
*@package pXP
*@file gen-MODProceLectura.php
*@author  (admin)
*@date 28-07-2026 03:46:03
*@description Clase que envia los parametros requeridos a la Base de datos para la ejecucion de las funciones, y que recibe la respuesta del resultado de la ejecucion de las mismas

 HISTORIAL DE MODIFICACIONES:
 #ISSUE                FECHA                AUTOR                DESCRIPCION
  #0                28-07-2026 03:46:03    admin             Creacion    
  #
*****************************************************************************************/

class MODProceLectura extends MODbase{
    
    function __construct(CTParametro $pParam){
        parent::__construct($pParam);
    }
            
    function listarProceLectura(){
        //Definicion de variables para ejecucion del procedimientp
        $this->procedimiento='factur.ft_proce_lectura_sel';
        $this->transaccion='FCT_prolec_SEL';
        $this->tipo_procedimiento='SEL';//tipo de transaccion
                
        //Definicion de la lista del resultado del query
		$this->captura('id_proce_lectura','int4');
		$this->captura('estado_reg','varchar');
		$this->captura('id_lectura','int4');
		$this->captura('id_categoria','int4');
		$this->captura('nro_cuenta','int4');
		$this->captura('codigo_ubica','varchar');
		$this->captura('clie_nombre','text');
		$this->captura('clie_direccion','varchar');
		$this->captura('nroserie_med','varchar');
		$this->captura('clie_nronit','numeric');
		$this->captura('clie_nomfac','varchar');
		$this->captura('desc_categoria','varchar');
		$this->captura('nro_digitos','int4');
		$this->captura('fecha_anterior','date');
		$this->captura('fecha_actual','date');
		$this->captura('lectura_anterior','numeric');
		$this->captura('lectura_actual','numeric');
		$this->captura('lectura_segunda','numeric');
		$this->captura('lecant_kwh','numeric');
		$this->captura('lecant_kvar','numeric');
		$this->captura('lectura_kwh','numeric');
		$this->captura('lectura_kvar','numeric');
		$this->captura('lectura_kw','numeric');
		$this->captura('consumo_cambio','numeric');
		$this->captura('consumo_peri','numeric');
		$this->captura('consumo_total','numeric');
		$this->captura('consumo_val','numeric');
		$this->captura('conexion_val','numeric');
		$this->captura('reconex_val','numeric');
		$this->captura('potencia_val','numeric');
		$this->captura('importe_total','numeric');
		$this->captura('importe_dev','numeric');
		$this->captura('saldo_imp_dev','numeric');
		$this->captura('fecha_vence','date');
		$this->captura('fecha_proxmed','date');
		$this->captura('fecha_proxemi','date');
		$this->captura('id_ruta','int4');
		$this->captura('id_ap_lectura','int4');
		$this->captura('nrodig_kwh','int4');
		$this->captura('nrodig_kvar','int4');
		$this->captura('multi_kwh','numeric');
		$this->captura('multi_kvar','numeric');
		$this->captura('multi_kw','numeric');
		$this->captura('promedio_val','numeric');
		$this->captura('ultima_lectura','numeric');
		$this->captura('cantidad_periodo','int4');
		$this->captura('saldo_credito','numeric');
		$this->captura('credito_pagado','numeric');
		$this->captura('tipo_lectura','numeric');
		$this->captura('periodo_corte','int4');
		$this->captura('importe_interes','numeric');
		$this->captura('consumo_anterior','numeric');
		$this->captura('potencia_contratada','numeric');
		$this->captura('factor_potencia','numeric');
		$this->captura('nro_cuenta_ant','varchar');
		$this->captura('consumo_promedio','numeric');
		$this->captura('consumo_dev','numeric');
		$this->captura('lec_realizada','numeric');
		$this->captura('mes_deuda','varchar');
		$this->captura('id_cliente','int4');
		$this->captura('cambio_kvar','numeric');
		$this->captura('id_ruta_b','int4');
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
            
    function insertarProceLectura(){
        //Definicion de variables para ejecucion del procedimiento
        $this->procedimiento='factur.ft_proce_lectura_ime';
        $this->transaccion='FCT_prolec_INS';
        $this->tipo_procedimiento='IME';
                
        //Define los parametros para la funcion
		$this->setParametro('estado_reg','estado_reg','varchar');
		$this->setParametro('id_lectura','id_lectura','int4');
		$this->setParametro('id_categoria','id_categoria','int4');
		$this->setParametro('nro_cuenta','nro_cuenta','int4');
		$this->setParametro('codigo_ubica','codigo_ubica','varchar');
		$this->setParametro('clie_nombre','clie_nombre','text');
		$this->setParametro('clie_direccion','clie_direccion','varchar');
		$this->setParametro('nroserie_med','nroserie_med','varchar');
		$this->setParametro('clie_nronit','clie_nronit','numeric');
		$this->setParametro('clie_nomfac','clie_nomfac','varchar');
		$this->setParametro('desc_categoria','desc_categoria','varchar');
		$this->setParametro('nro_digitos','nro_digitos','int4');
		$this->setParametro('fecha_anterior','fecha_anterior','date');
		$this->setParametro('fecha_actual','fecha_actual','date');
		$this->setParametro('lectura_anterior','lectura_anterior','numeric');
		$this->setParametro('lectura_actual','lectura_actual','numeric');
		$this->setParametro('lectura_segunda','lectura_segunda','numeric');
		$this->setParametro('lecant_kwh','lecant_kwh','numeric');
		$this->setParametro('lecant_kvar','lecant_kvar','numeric');
		$this->setParametro('lectura_kwh','lectura_kwh','numeric');
		$this->setParametro('lectura_kvar','lectura_kvar','numeric');
		$this->setParametro('lectura_kw','lectura_kw','numeric');
		$this->setParametro('consumo_cambio','consumo_cambio','numeric');
		$this->setParametro('consumo_peri','consumo_peri','numeric');
		$this->setParametro('consumo_total','consumo_total','numeric');
		$this->setParametro('consumo_val','consumo_val','numeric');
		$this->setParametro('conexion_val','conexion_val','numeric');
		$this->setParametro('reconex_val','reconex_val','numeric');
		$this->setParametro('potencia_val','potencia_val','numeric');
		$this->setParametro('importe_total','importe_total','numeric');
		$this->setParametro('importe_dev','importe_dev','numeric');
		$this->setParametro('saldo_imp_dev','saldo_imp_dev','numeric');
		$this->setParametro('fecha_vence','fecha_vence','date');
		$this->setParametro('fecha_proxmed','fecha_proxmed','date');
		$this->setParametro('fecha_proxemi','fecha_proxemi','date');
		$this->setParametro('id_ruta','id_ruta','int4');
		$this->setParametro('id_ap_lectura','id_ap_lectura','int4');
		$this->setParametro('nrodig_kwh','nrodig_kwh','int4');
		$this->setParametro('nrodig_kvar','nrodig_kvar','int4');
		$this->setParametro('multi_kwh','multi_kwh','numeric');
		$this->setParametro('multi_kvar','multi_kvar','numeric');
		$this->setParametro('multi_kw','multi_kw','numeric');
		$this->setParametro('promedio_val','promedio_val','numeric');
		$this->setParametro('ultima_lectura','ultima_lectura','numeric');
		$this->setParametro('cantidad_periodo','cantidad_periodo','int4');
		$this->setParametro('saldo_credito','saldo_credito','numeric');
		$this->setParametro('credito_pagado','credito_pagado','numeric');
		$this->setParametro('tipo_lectura','tipo_lectura','numeric');
		$this->setParametro('periodo_corte','periodo_corte','int4');
		$this->setParametro('importe_interes','importe_interes','numeric');
		$this->setParametro('consumo_anterior','consumo_anterior','numeric');
		$this->setParametro('potencia_contratada','potencia_contratada','numeric');
		$this->setParametro('factor_potencia','factor_potencia','numeric');
		$this->setParametro('nro_cuenta_ant','nro_cuenta_ant','varchar');
		$this->setParametro('consumo_promedio','consumo_promedio','numeric');
		$this->setParametro('consumo_dev','consumo_dev','numeric');
		$this->setParametro('lec_realizada','lec_realizada','numeric');
		$this->setParametro('mes_deuda','mes_deuda','varchar');
		$this->setParametro('id_cliente','id_cliente','int4');
		$this->setParametro('cambio_kvar','cambio_kvar','numeric');
		$this->setParametro('id_ruta_b','id_ruta_b','int4');

        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();

        //Devuelve la respuesta
        return $this->respuesta;
    }
            
    function modificarProceLectura(){
        //Definicion de variables para ejecucion del procedimiento
        $this->procedimiento='factur.ft_proce_lectura_ime';
        $this->transaccion='FCT_prolec_MOD';
        $this->tipo_procedimiento='IME';
                
        //Define los parametros para la funcion
		$this->setParametro('id_proce_lectura','id_proce_lectura','int4');
		$this->setParametro('estado_reg','estado_reg','varchar');
		$this->setParametro('id_lectura','id_lectura','int4');
		$this->setParametro('id_categoria','id_categoria','int4');
		$this->setParametro('nro_cuenta','nro_cuenta','int4');
		$this->setParametro('codigo_ubica','codigo_ubica','varchar');
		$this->setParametro('clie_nombre','clie_nombre','text');
		$this->setParametro('clie_direccion','clie_direccion','varchar');
		$this->setParametro('nroserie_med','nroserie_med','varchar');
		$this->setParametro('clie_nronit','clie_nronit','numeric');
		$this->setParametro('clie_nomfac','clie_nomfac','varchar');
		$this->setParametro('desc_categoria','desc_categoria','varchar');
		$this->setParametro('nro_digitos','nro_digitos','int4');
		$this->setParametro('fecha_anterior','fecha_anterior','date');
		$this->setParametro('fecha_actual','fecha_actual','date');
		$this->setParametro('lectura_anterior','lectura_anterior','numeric');
		$this->setParametro('lectura_actual','lectura_actual','numeric');
		$this->setParametro('lectura_segunda','lectura_segunda','numeric');
		$this->setParametro('lecant_kwh','lecant_kwh','numeric');
		$this->setParametro('lecant_kvar','lecant_kvar','numeric');
		$this->setParametro('lectura_kwh','lectura_kwh','numeric');
		$this->setParametro('lectura_kvar','lectura_kvar','numeric');
		$this->setParametro('lectura_kw','lectura_kw','numeric');
		$this->setParametro('consumo_cambio','consumo_cambio','numeric');
		$this->setParametro('consumo_peri','consumo_peri','numeric');
		$this->setParametro('consumo_total','consumo_total','numeric');
		$this->setParametro('consumo_val','consumo_val','numeric');
		$this->setParametro('conexion_val','conexion_val','numeric');
		$this->setParametro('reconex_val','reconex_val','numeric');
		$this->setParametro('potencia_val','potencia_val','numeric');
		$this->setParametro('importe_total','importe_total','numeric');
		$this->setParametro('importe_dev','importe_dev','numeric');
		$this->setParametro('saldo_imp_dev','saldo_imp_dev','numeric');
		$this->setParametro('fecha_vence','fecha_vence','date');
		$this->setParametro('fecha_proxmed','fecha_proxmed','date');
		$this->setParametro('fecha_proxemi','fecha_proxemi','date');
		$this->setParametro('id_ruta','id_ruta','int4');
		$this->setParametro('id_ap_lectura','id_ap_lectura','int4');
		$this->setParametro('nrodig_kwh','nrodig_kwh','int4');
		$this->setParametro('nrodig_kvar','nrodig_kvar','int4');
		$this->setParametro('multi_kwh','multi_kwh','numeric');
		$this->setParametro('multi_kvar','multi_kvar','numeric');
		$this->setParametro('multi_kw','multi_kw','numeric');
		$this->setParametro('promedio_val','promedio_val','numeric');
		$this->setParametro('ultima_lectura','ultima_lectura','numeric');
		$this->setParametro('cantidad_periodo','cantidad_periodo','int4');
		$this->setParametro('saldo_credito','saldo_credito','numeric');
		$this->setParametro('credito_pagado','credito_pagado','numeric');
		$this->setParametro('tipo_lectura','tipo_lectura','numeric');
		$this->setParametro('periodo_corte','periodo_corte','int4');
		$this->setParametro('importe_interes','importe_interes','numeric');
		$this->setParametro('consumo_anterior','consumo_anterior','numeric');
		$this->setParametro('potencia_contratada','potencia_contratada','numeric');
		$this->setParametro('factor_potencia','factor_potencia','numeric');
		$this->setParametro('nro_cuenta_ant','nro_cuenta_ant','varchar');
		$this->setParametro('consumo_promedio','consumo_promedio','numeric');
		$this->setParametro('consumo_dev','consumo_dev','numeric');
		$this->setParametro('lec_realizada','lec_realizada','numeric');
		$this->setParametro('mes_deuda','mes_deuda','varchar');
		$this->setParametro('id_cliente','id_cliente','int4');
		$this->setParametro('cambio_kvar','cambio_kvar','numeric');
		$this->setParametro('id_ruta_b','id_ruta_b','int4');

        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();

        //Devuelve la respuesta
        return $this->respuesta;
    }
            
    function eliminarProceLectura(){
        //Definicion de variables para ejecucion del procedimiento
        $this->procedimiento='factur.ft_proce_lectura_ime';
        $this->transaccion='FCT_prolec_ELI';
        $this->tipo_procedimiento='IME';
                
        //Define los parametros para la funcion
		$this->setParametro('id_proce_lectura','id_proce_lectura','int4');

        //Ejecuta la instruccion
        $this->armarConsulta();
        $this->ejecutarConsulta();

        //Devuelve la respuesta
        return $this->respuesta;
    }
            
}
?>