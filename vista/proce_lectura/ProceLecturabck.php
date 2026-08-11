<?php
/****************************************************************************************
*@package pXP
*@file gen-ProceLectura.php
*@author  (admin)
*@date 28-07-2026 03:46:03
*@description Archivo con la interfaz de usuario que permite la ejecucion de todas las funcionalidades del sistema

HISTORIAL DE MODIFICACIONES:
#ISSUE                FECHA                AUTOR                DESCRIPCION
 #0                28-07-2026 03:46:03    admin            Creacion    
 #   

*******************************************************************************************/

header("content-type: text/javascript; charset=UTF-8");
?>
<script>
Phx.vista.ProceLectura=Ext.extend(Phx.gridInterfaz,{

    constructor:function(config){
        this.maestro=config.maestro;
        //llama al constructor de la clase padre
        Phx.vista.ProceLectura.superclass.constructor.call(this,config);
        // 2. Definir botones ANTES de init()
        this.addButton('btnLlamar', {
            text: 'Registrar Lectura',
            iconCls: 'bchecklist',
            disabled: false,
            handler: this.guardarLectura,
            tooltip: '<b>Activar lecturacion</b><br/>Activar lecturas por periodo'
        });

        this.init();
        this.load({params:{start:0, limit:this.tam_pag}})
    },
            
    Atributos:[
        {
            //configuracion del componente
            config:{
                    labelSeparator:'',
                    inputType:'hidden',
                    name: 'id_proce_lectura'
            },
            type:'Field',
            form:true 
        },
        {
            config:{
                name: 'estado_reg',
                fieldLabel: 'Estado Reg.',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:10
            },
                type:'TextField',
                filters:{pfiltro:'prolec.estado_reg',type:'string'},
                id_grupo:1,
                grid:true,
                form:false
		},
        {
            config: {
                name: 'id_lectura',
                fieldLabel: 'id_lectura',
                allowBlank: false,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_/control/Clase/Metodo',
                    id: 'id_',
                    root: 'datos',
                    sortInfo: {
                        field: 'nombre',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_', 'nombre', 'codigo'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'prolec.nombre#prolec.codigo'}
                }),
                valueField: 'id_',
                displayField: 'nombre',
                gdisplayField: 'desc_',
                hiddenName: 'id_lectura',
                forceSelection: true,
                typeAhead: false,
                triggerAction: 'all',
                lazyRender: true,
                mode: 'remote',
                pageSize: 15,
                queryDelay: 1000,
                anchor: '100%',
                gwidth: 150,
                minChars: 2,
                renderer : function(value, p, record) {
                    return String.format('{0}', record.data['desc_']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'prolec.nombre',type: 'string'},
            grid: true,
            form: true
        },
        {
            config: {
                name: 'id_categoria',
                fieldLabel: 'id_categoria',
                allowBlank: false,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_/control/Clase/Metodo',
                    id: 'id_',
                    root: 'datos',
                    sortInfo: {
                        field: 'nombre',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_', 'nombre', 'codigo'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'prolec.nombre#prolec.codigo'}
                }),
                valueField: 'id_',
                displayField: 'nombre',
                gdisplayField: 'desc_',
                hiddenName: 'id_categoria',
                forceSelection: true,
                typeAhead: false,
                triggerAction: 'all',
                lazyRender: true,
                mode: 'remote',
                pageSize: 15,
                queryDelay: 1000,
                anchor: '100%',
                gwidth: 150,
                minChars: 2,
                renderer : function(value, p, record) {
                    return String.format('{0}', record.data['desc_']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'prolec.nombre',type: 'string'},
            grid: true,
            form: true
        },
        {
            config:{
                name: 'nro_cuenta',
                fieldLabel: 'nro_cuenta',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.nro_cuenta',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'codigo_ubica',
                fieldLabel: 'codigo_ubica',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:20
            },
                type:'TextField',
                filters:{pfiltro:'prolec.codigo_ubica',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'clie_nombre',
                fieldLabel: 'clie_nombre',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:-1
            },
                type:'TextField',
                filters:{pfiltro:'prolec.clie_nombre',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'clie_direccion',
                fieldLabel: 'clie_direccion',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:150
            },
                type:'TextField',
                filters:{pfiltro:'prolec.clie_direccion',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'nroserie_med',
                fieldLabel: 'nroserie_med',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:18
            },
                type:'TextField',
                filters:{pfiltro:'prolec.nroserie_med',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'clie_nronit',
                fieldLabel: 'clie_nronit',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:786432
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.clie_nronit',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'clie_nomfac',
                fieldLabel: 'clie_nomfac',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:100
            },
                type:'TextField',
                filters:{pfiltro:'prolec.clie_nomfac',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'desc_categoria',
                fieldLabel: 'desc_categoria',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:50
            },
                type:'TextField',
                filters:{pfiltro:'prolec.desc_categoria',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'nro_digitos',
                fieldLabel: 'nro_digitos',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.nro_digitos',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'fecha_anterior',
                fieldLabel: 'fecha_anterior',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_anterior',type:'date'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'fecha_actual',
                fieldLabel: 'fecha_actual',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_actual',type:'date'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lectura_anterior',
                fieldLabel: 'lectura_anterior',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lectura_anterior',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lectura_actual',
                fieldLabel: 'lectura_actual',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lectura_actual',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lectura_segunda',
                fieldLabel: 'lectura_segunda',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lectura_segunda',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lecant_kwh',
                fieldLabel: 'lecant_kwh',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lecant_kwh',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lecant_kvar',
                fieldLabel: 'lecant_kvar',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lecant_kvar',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lectura_kwh',
                fieldLabel: 'lectura_kwh',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lectura_kwh',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lectura_kvar',
                fieldLabel: 'lectura_kvar',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lectura_kvar',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lectura_kw',
                fieldLabel: 'lectura_kw',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lectura_kw',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_cambio',
                fieldLabel: 'consumo_cambio',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_cambio',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_peri',
                fieldLabel: 'consumo_peri',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_peri',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_total',
                fieldLabel: 'consumo_total',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_total',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_val',
                fieldLabel: 'consumo_val',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_val',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'conexion_val',
                fieldLabel: 'conexion_val',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.conexion_val',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'reconex_val',
                fieldLabel: 'reconex_val',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.reconex_val',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'potencia_val',
                fieldLabel: 'potencia_val',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.potencia_val',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'importe_total',
                fieldLabel: 'importe_total',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.importe_total',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'importe_dev',
                fieldLabel: 'importe_dev',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.importe_dev',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'saldo_imp_dev',
                fieldLabel: 'saldo_imp_dev',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.saldo_imp_dev',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'fecha_vence',
                fieldLabel: 'fecha_vence',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_vence',type:'date'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'fecha_proxmed',
                fieldLabel: 'fecha_proxmed',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_proxmed',type:'date'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'fecha_proxemi',
                fieldLabel: 'fecha_proxemi',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_proxemi',type:'date'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config: {
                name: 'id_ruta',
                fieldLabel: 'id_ruta',
                allowBlank: true,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_/control/Clase/Metodo',
                    id: 'id_',
                    root: 'datos',
                    sortInfo: {
                        field: 'nombre',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_', 'nombre', 'codigo'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'prolec.nombre#prolec.codigo'}
                }),
                valueField: 'id_',
                displayField: 'nombre',
                gdisplayField: 'desc_',
                hiddenName: 'id_ruta',
                forceSelection: true,
                typeAhead: false,
                triggerAction: 'all',
                lazyRender: true,
                mode: 'remote',
                pageSize: 15,
                queryDelay: 1000,
                anchor: '100%',
                gwidth: 150,
                minChars: 2,
                renderer : function(value, p, record) {
                    return String.format('{0}', record.data['desc_']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'prolec.nombre',type: 'string'},
            grid: true,
            form: true
        },
        {
            config: {
                name: 'id_ap_lectura',
                fieldLabel: 'id_ap_lectura',
                allowBlank: true,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_/control/Clase/Metodo',
                    id: 'id_',
                    root: 'datos',
                    sortInfo: {
                        field: 'nombre',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_', 'nombre', 'codigo'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'prolec.nombre#prolec.codigo'}
                }),
                valueField: 'id_',
                displayField: 'nombre',
                gdisplayField: 'desc_',
                hiddenName: 'id_ap_lectura',
                forceSelection: true,
                typeAhead: false,
                triggerAction: 'all',
                lazyRender: true,
                mode: 'remote',
                pageSize: 15,
                queryDelay: 1000,
                anchor: '100%',
                gwidth: 150,
                minChars: 2,
                renderer : function(value, p, record) {
                    return String.format('{0}', record.data['desc_']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'prolec.nombre',type: 'string'},
            grid: true,
            form: true
        },
        {
            config:{
                name: 'nrodig_kwh',
                fieldLabel: 'nrodig_kwh',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.nrodig_kwh',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'nrodig_kvar',
                fieldLabel: 'nrodig_kvar',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.nrodig_kvar',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'multi_kwh',
                fieldLabel: 'multi_kwh',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.multi_kwh',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'multi_kvar',
                fieldLabel: 'multi_kvar',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.multi_kvar',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'multi_kw',
                fieldLabel: 'multi_kw',
                allowBlank: false,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.multi_kw',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'promedio_val',
                fieldLabel: 'promedio_val',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.promedio_val',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'ultima_lectura',
                fieldLabel: 'ultima_lectura',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.ultima_lectura',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'cantidad_periodo',
                fieldLabel: 'cantidad_periodo',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.cantidad_periodo',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'saldo_credito',
                fieldLabel: 'saldo_credito',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.saldo_credito',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'credito_pagado',
                fieldLabel: 'credito_pagado',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.credito_pagado',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'tipo_lectura',
                fieldLabel: 'tipo_lectura',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:65536
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.tipo_lectura',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'periodo_corte',
                fieldLabel: 'periodo_corte',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.periodo_corte',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'importe_interes',
                fieldLabel: 'importe_interes',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.importe_interes',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_anterior',
                fieldLabel: 'consumo_anterior',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_anterior',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'potencia_contratada',
                fieldLabel: 'potencia_contratada',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.potencia_contratada',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'factor_potencia',
                fieldLabel: 'factor_potencia',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.factor_potencia',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'nro_cuenta_ant',
                fieldLabel: 'nro_cuenta_ant',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:20
            },
                type:'TextField',
                filters:{pfiltro:'prolec.nro_cuenta_ant',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_promedio',
                fieldLabel: 'consumo_promedio',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_promedio',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'consumo_dev',
                fieldLabel: 'consumo_dev',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.consumo_dev',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'lec_realizada',
                fieldLabel: 'lec_realizada',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:131072
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.lec_realizada',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config:{
                name: 'mes_deuda',
                fieldLabel: 'mes_deuda',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:36
            },
                type:'TextField',
                filters:{pfiltro:'prolec.mes_deuda',type:'string'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config: {
                name: 'id_cliente',
                fieldLabel: 'id_cliente',
                allowBlank: true,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_/control/Clase/Metodo',
                    id: 'id_',
                    root: 'datos',
                    sortInfo: {
                        field: 'nombre',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_', 'nombre', 'codigo'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'prolec.nombre#prolec.codigo'}
                }),
                valueField: 'id_',
                displayField: 'nombre',
                gdisplayField: 'desc_',
                hiddenName: 'id_cliente',
                forceSelection: true,
                typeAhead: false,
                triggerAction: 'all',
                lazyRender: true,
                mode: 'remote',
                pageSize: 15,
                queryDelay: 1000,
                anchor: '100%',
                gwidth: 150,
                minChars: 2,
                renderer : function(value, p, record) {
                    return String.format('{0}', record.data['desc_']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'prolec.nombre',type: 'string'},
            grid: true,
            form: true
        },
        {
            config:{
                name: 'cambio_kvar',
                fieldLabel: 'cambio_kvar',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:1179650
            },
                type:'NumberField',
                filters:{pfiltro:'prolec.cambio_kvar',type:'numeric'},
                id_grupo:1,
                grid:true,
                form:true
		},
        {
            config: {
                name: 'id_ruta_b',
                fieldLabel: 'id_ruta_b',
                allowBlank: true,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_/control/Clase/Metodo',
                    id: 'id_',
                    root: 'datos',
                    sortInfo: {
                        field: 'nombre',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_', 'nombre', 'codigo'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'prolec.nombre#prolec.codigo'}
                }),
                valueField: 'id_',
                displayField: 'nombre',
                gdisplayField: 'desc_',
                hiddenName: 'id_ruta_b',
                forceSelection: true,
                typeAhead: false,
                triggerAction: 'all',
                lazyRender: true,
                mode: 'remote',
                pageSize: 15,
                queryDelay: 1000,
                anchor: '100%',
                gwidth: 150,
                minChars: 2,
                renderer : function(value, p, record) {
                    return String.format('{0}', record.data['desc_']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'prolec.nombre',type: 'string'},
            grid: true,
            form: true
        },
        {
            config:{
                name: 'usr_reg',
                fieldLabel: 'Creado por',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'Field',
                filters:{pfiltro:'usu1.cuenta',type:'string'},
                id_grupo:1,
                grid:true,
                form:false
		},
        {
            config:{
                name: 'fecha_reg',
                fieldLabel: 'Fecha creación',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y H:i:s'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_reg',type:'date'},
                id_grupo:1,
                grid:true,
                form:false
		},
        {
            config:{
                name: 'id_usuario_ai',
                fieldLabel: 'Fecha creación',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'Field',
                filters:{pfiltro:'prolec.id_usuario_ai',type:'numeric'},
                id_grupo:1,
                grid:false,
                form:false
		},
        {
            config:{
                name: 'usuario_ai',
                fieldLabel: 'Funcionaro AI',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:300
            },
                type:'TextField',
                filters:{pfiltro:'prolec.usuario_ai',type:'string'},
                id_grupo:1,
                grid:true,
                form:false
		},
        {
            config:{
                name: 'usr_mod',
                fieldLabel: 'Modificado por',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
            	maxLength:4
            },
                type:'Field',
                filters:{pfiltro:'usu2.cuenta',type:'string'},
                id_grupo:1,
                grid:true,
                form:false
		},
        {
            config:{
                name: 'fecha_mod',
                fieldLabel: 'Fecha Modif.',
                allowBlank: true,
                anchor: '80%',
                gwidth: 100,
                            format: 'd/m/Y', 
                            renderer:function (value,p,record){return value?value.dateFormat('d/m/Y H:i:s'):''}
            },
                type:'DateField',
                filters:{pfiltro:'prolec.fecha_mod',type:'date'},
                id_grupo:1,
                grid:true,
                form:false
		}
    ],
    tam_pag:50,    
    title:'Proce Lectura',
    ActSave:'../../sis_factur/control/ProceLectura/insertarProceLectura',
    ActDel:'../../sis_factur/control/ProceLectura/eliminarProceLectura',
    ActList:'../../sis_factur/control/ProceLectura/listarProceLectura',
    id_store:'id_proce_lectura',
    fields: [
		{name:'id_proce_lectura', type: 'numeric'},
		{name:'estado_reg', type: 'string'},
		{name:'id_lectura', type: 'numeric'},
		{name:'id_categoria', type: 'numeric'},
		{name:'nro_cuenta', type: 'numeric'},
		{name:'codigo_ubica', type: 'string'},
		{name:'clie_nombre', type: 'string'},
		{name:'clie_direccion', type: 'string'},
		{name:'nroserie_med', type: 'string'},
		{name:'clie_nronit', type: 'numeric'},
		{name:'clie_nomfac', type: 'string'},
		{name:'desc_categoria', type: 'string'},
		{name:'nro_digitos', type: 'numeric'},
		{name:'fecha_anterior', type: 'date',dateFormat:'Y-m-d'},
		{name:'fecha_actual', type: 'date',dateFormat:'Y-m-d'},
		{name:'lectura_anterior', type: 'numeric'},
		{name:'lectura_actual', type: 'numeric'},
		{name:'lectura_segunda', type: 'numeric'},
		{name:'lecant_kwh', type: 'numeric'},
		{name:'lecant_kvar', type: 'numeric'},
		{name:'lectura_kwh', type: 'numeric'},
		{name:'lectura_kvar', type: 'numeric'},
		{name:'lectura_kw', type: 'numeric'},
		{name:'consumo_cambio', type: 'numeric'},
		{name:'consumo_peri', type: 'numeric'},
		{name:'consumo_total', type: 'numeric'},
		{name:'consumo_val', type: 'numeric'},
		{name:'conexion_val', type: 'numeric'},
		{name:'reconex_val', type: 'numeric'},
		{name:'potencia_val', type: 'numeric'},
		{name:'importe_total', type: 'numeric'},
		{name:'importe_dev', type: 'numeric'},
		{name:'saldo_imp_dev', type: 'numeric'},
		{name:'fecha_vence', type: 'date',dateFormat:'Y-m-d'},
		{name:'fecha_proxmed', type: 'date',dateFormat:'Y-m-d'},
		{name:'fecha_proxemi', type: 'date',dateFormat:'Y-m-d'},
		{name:'id_ruta', type: 'numeric'},
		{name:'id_ap_lectura', type: 'numeric'},
		{name:'nrodig_kwh', type: 'numeric'},
		{name:'nrodig_kvar', type: 'numeric'},
		{name:'multi_kwh', type: 'numeric'},
		{name:'multi_kvar', type: 'numeric'},
		{name:'multi_kw', type: 'numeric'},
		{name:'promedio_val', type: 'numeric'},
		{name:'ultima_lectura', type: 'numeric'},
		{name:'cantidad_periodo', type: 'numeric'},
		{name:'saldo_credito', type: 'numeric'},
		{name:'credito_pagado', type: 'numeric'},
		{name:'tipo_lectura', type: 'numeric'},
		{name:'periodo_corte', type: 'numeric'},
		{name:'importe_interes', type: 'numeric'},
		{name:'consumo_anterior', type: 'numeric'},
		{name:'potencia_contratada', type: 'numeric'},
		{name:'factor_potencia', type: 'numeric'},
		{name:'nro_cuenta_ant', type: 'string'},
		{name:'consumo_promedio', type: 'numeric'},
		{name:'consumo_dev', type: 'numeric'},
		{name:'lec_realizada', type: 'numeric'},
		{name:'mes_deuda', type: 'string'},
		{name:'id_cliente', type: 'numeric'},
		{name:'cambio_kvar', type: 'numeric'},
		{name:'id_ruta_b', type: 'numeric'},
		{name:'id_usuario_reg', type: 'numeric'},
		{name:'fecha_reg', type: 'date',dateFormat:'Y-m-d H:i:s.u'},
		{name:'id_usuario_ai', type: 'numeric'},
		{name:'usuario_ai', type: 'string'},
		{name:'id_usuario_mod', type: 'numeric'},
		{name:'fecha_mod', type: 'date',dateFormat:'Y-m-d H:i:s.u'},
		{name:'usr_reg', type: 'string'},
		{name:'usr_mod', type: 'string'},
        
    ],
    sortInfo:{
        field: 'id_proce_lectura',
        direction: 'ASC'
    },
    bdel:true,
    bsave:true,
    iniciarEventos: function(){
		
	},
	preparaMenu: function (tb) {
        // llamada funcion clace padre
        Phx.vista.ClieDesc.superclass.preparaMenu.call(this, tb)

    },
    onButtonNew: function () {
		//var_dump(this.maestro.id_ruta); exit();
        Phx.vista.ClieDesc.superclass.onButtonNew.call(this);
        this.getComponente('id_ruta').setValue(this.maestro.id_ruta);
    },
    onReloadPage: function (m) {
        this.maestro = m;
        console.log(this.maestro);
        this.store.baseParams = {id_ruta: this.maestro.id_ruta};
        this.load({params: {start: 0, limit: 50}})
    },
    guardarLectura: function() {
        // 1. Ocultar todos los campos del formulario
        this.Atributos.forEach(function(attr) {
            if (this.getComponente(attr.config.name)) {
                this.ocultarComponente(this.getComponente(attr.config.name));
            }
        }, this);

        // 2. Mostrar únicamente los requeridos
        this.mostrarComponente(this.getComponente('lectura_actual'));
        this.mostrarComponente(this.getComponente('tipo_lectura'));

        // 3. Abrir la ventana de formulario
        this.onButtonNew(); // o this.onButtonEdit() según corresponda
    }

})
</script>
        
        