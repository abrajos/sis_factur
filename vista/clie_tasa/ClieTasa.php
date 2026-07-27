<?php
/****************************************************************************************
*@package pXP
*@file gen-ClieTasa.php
*@author  (admin)
*@date 25-07-2026 20:47:35
*@description Archivo con la interfaz de usuario que permite la ejecucion de todas las funcionalidades del sistema

HISTORIAL DE MODIFICACIONES:
#ISSUE                FECHA                AUTOR                DESCRIPCION
 #0                25-07-2026 20:47:35    admin            Creacion    
 #   

*******************************************************************************************/

header("content-type: text/javascript; charset=UTF-8");
?>
<script>
Phx.vista.ClieTasa=Ext.extend(Phx.gridInterfaz,{

    constructor:function(config){
        this.maestro=config.maestro;
        //llama al constructor de la clase padre
        Phx.vista.ClieTasa.superclass.constructor.call(this,config);
        this.init();
        //this.load({params:{start:0, limit:this.tam_pag}})
        this.iniciarEventos();
    },
            
    Atributos:[
        {
            //configuracion del componente
            config:{
                    labelSeparator:'',
                    inputType:'hidden',
                    name: 'id_clie_tasa'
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
                filters:{pfiltro:'clitas.estado_reg',type:'string'},
                id_grupo:1,
                grid:true,
                form:false
		},
        {
            //configuracion del componente
            config:{
                    labelSeparator:'',
                    inputType:'hidden',
                    name: 'id_cliente'
            },
            type:'Field',
            form:true 
        },
        {
            config: {
                name: 'id_tasa',
                fieldLabel: 'Tasa',
                allowBlank: false,
                emptyText: 'Elija una opción...',
                store: new Ext.data.JsonStore({
                    url: '../../sis_factur/control/Tasa/listarTasa',
                    id: 'id_tasa',
                    root: 'datos',
                    sortInfo: {
                        field: 'desc_tasa',
                        direction: 'ASC'
                    },
                    totalProperty: 'total',
                    fields: ['id_tasa', 'desc_tasa', 'tasa_porcen'],
                    remoteSort: true,
                    baseParams: {par_filtro: 'tasa.desc_tasa#tasa.tasa_porcen'}
                }),
                valueField: 'id_tasa',
                displayField: 'desc_tasa',
                gdisplayField: 'desc_tasa',
                hiddenName: 'id_tasa',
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
                    return String.format('{0}', record.data['desc_tasa']);
                }
            },
            type: 'ComboBox',
            id_grupo: 0,
            filters: {pfiltro: 'movtip.desc_tasa',type: 'string'},
            grid: true,
            form: true
        },
        {
                config: {
                    name: 'sw_aplica',
                    fieldLabel: 'Aplica',
                    gwidth: 100,
                    items: [
                        {boxLabel: 'Si', name: 'trg-auto', inputValue: 'si'},
                        {boxLabel: 'No', name: 'trg-auto', inputValue: 'no',checked: true},
                    ]
                },
                type: 'RadioGroupField',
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
                filters:{pfiltro:'clitas.fecha_reg',type:'date'},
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
                filters:{pfiltro:'clitas.id_usuario_ai',type:'numeric'},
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
                filters:{pfiltro:'clitas.usuario_ai',type:'string'},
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
                filters:{pfiltro:'clitas.fecha_mod',type:'date'},
                id_grupo:1,
                grid:true,
                form:false
		}
    ],
    tam_pag:50,    
    title:'Cliente Tasa',
    ActSave:'../../sis_factur/control/ClieTasa/insertarClieTasa',
    ActDel:'../../sis_factur/control/ClieTasa/eliminarClieTasa',
    ActList:'../../sis_factur/control/ClieTasa/listarClieTasa',
    id_store:'id_clie_tasa',
    fields: [
		{name:'id_clie_tasa', type: 'numeric'},
		{name:'estado_reg', type: 'string'},
		{name:'id_cliente', type: 'string'},
		{name:'id_tasa', type: 'numeric'},
		{name:'sw_aplica', type: 'string'},
		{name:'id_usuario_reg', type: 'numeric'},
		{name:'fecha_reg', type: 'date',dateFormat:'Y-m-d H:i:s.u'},
		{name:'id_usuario_ai', type: 'numeric'},
		{name:'usuario_ai', type: 'string'},
		{name:'id_usuario_mod', type: 'numeric'},
		{name:'fecha_mod', type: 'date',dateFormat:'Y-m-d H:i:s.u'},
		{name:'usr_reg', type: 'string'},
		{name:'usr_mod', type: 'string'},
        {name:'desc_tasa', type: 'Astring'},
    ],
    sortInfo:{
        field: 'id_clie_tasa',
        direction: 'ASC'
    },
    bdel:true,
    bsave:true,
    iniciarEventos: function(){
		
	},

	preparaMenu: function (tb) {
        // llamada funcion clace padre
        Phx.vista.ClieTasa.superclass.preparaMenu.call(this, tb)

    },
    onButtonNew: function () {
        Phx.vista.ClieTasa.superclass.onButtonNew.call(this);
        this.getComponente('id_cliente').setValue(this.maestro.id_cliente);
    },
    onReloadPage: function (m) {
        this.maestro = m;
        console.log(this.maestro);

        this.store.baseParams = {id_cliente: this.maestro.id_cliente};


        this.load({params: {start: 0, limit: 50}})
    },

})
</script>
        
        