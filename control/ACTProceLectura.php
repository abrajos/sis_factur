<?php
/****************************************************************************************
*@package pXP
*@file ACTProceLectura.php
*@author Victor Antonio Zurita Borja
*@date 28-07-2026 03:46:03
*@description Clase que recibe los parametros enviados por la vista para mandar a la capa de Modelo

 HISTORIAL DE MODIFICACIONES:
 #ISSUE                FECHA                AUTOR                DESCRIPCION
  #0                28-07-2026 03:46:03    admin             Creacion    
  #
*****************************************************************************************/
#[\AllowDynamicProperties]
class ACTProceLectura extends ACTbase{    
            
    function listarProceLectura(){
		$this->objParam->defecto('ordenacion','id_proce_lectura');

        if($this->objParam->getParametro('id_ruta')!=''){
			$this->objParam->addFiltro("ruta.id_ruta = ".$this->objParam->getParametro('id_ruta'));	
		}

        $this->objParam->defecto('dir_ordenacion','asc');
		if($this->objParam->getParametro('tipoReporte')=='excel_grid' || $this->objParam->getParametro('tipoReporte')=='pdf_grid'){
            $this->objReporte = new Reporte($this->objParam,$this);
            $this->res = $this->objReporte->generarReporteListado('MODProceLectura','listarProceLectura');
        } else{
        	$this->objFunc=$this->create('MODProceLectura');
            
        	$this->res=$this->objFunc->listarProceLectura($this->objParam);
        }
        $this->res->imprimirRespuesta($this->res->generarJson());
    }
                
    function insertarProceLectura(){
        $this->objFunc=$this->create('MODProceLectura');    
        if($this->objParam->insertar('id_proce_lectura')){
            $this->res=$this->objFunc->insertarProceLectura($this->objParam);            
        } else{            
            $this->res=$this->objFunc->modificarProceLectura($this->objParam);
        }
        $this->res->imprimirRespuesta($this->res->generarJson());
    }
                        
    function eliminarProceLectura(){
        	$this->objFunc=$this->create('MODProceLectura');    
        $this->res=$this->objFunc->eliminarProceLectura($this->objParam);
        $this->res->imprimirRespuesta($this->res->generarJson());
    }
            
}

?>