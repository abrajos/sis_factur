<?php
/**
*@package pXP
*@file gen-Ruta.php
*@author  (admin)
*@date 15-11-2025 08:14:52
*@description Archivo con la interfaz de usuario que permite la ejecucion de todas las funcionalidades del sistema
*/

header("content-type: text/javascript; charset=UTF-8");
?>
<script>
Phx.vista.Ruta=Ext.extend(Phx.gridInterfaz,{

	constructor: function(config){
        this.maestro = config.maestro;
        
        // 1. Constructor padre
        Phx.vista.Ruta.superclass.constructor.call(this, config);
        
        // 2. Definir botones ANTES de init()
        this.addButton('btnLlamar', {
            text: 'Activar lecturacion',
            iconCls: 'bchecklist',
            disabled: false,
            handler: this.activarRutas,
            tooltip: '<b>Activar lecturacion</b><br/>Activar lecturas por periodo'
        });

        // 3. Inicializar vista y cargar datos
        this.init();
        this.load({params: {start: 0, limit: this.tam_pag}});
    }, // <-- OJO CON ESTA COMA OBLIGATORIA	
	Atributos:[
		{
			//configuracion del componente
			config:{
					labelSeparator:'',
					inputType:'hidden',
					name: 'id_ruta'
			},
			type:'Field',
			form:true 
		},
		{
			//configuracion del componente
			config:{
					labelSeparator:'',
					inputType:'hidden',
					name: 'id_param'
			},
			type:'Field',
			form:true 
		},
		{
			config:{
				name: 'cod_ruta',
				fieldLabel: 'Codigo Ruta',
				allowBlank: false,
				anchor: '80%',
				gwidth: 100,
				maxLength:15
			},
				type:'TextField',
				filters:{pfiltro:'ruta.cod_ruta',type:'string'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'desc_ruta',
				fieldLabel: 'Descripción Ruta',
				allowBlank: false,
				anchor: '80%',
				gwidth: 100,
				maxLength:150
			},
				type:'TextField',
				filters:{pfiltro:'ruta.desc_ruta',type:'string'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'clientes',
				fieldLabel: 'Clientes',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
				maxLength:4
			},
				type:'NumberField',
				filters:{pfiltro:'ruta.clientes',type:'numeric'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'zona_ruta',
				fieldLabel: 'Zona Ruta',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
				maxLength:65536
			},
				type:'NumberField',
				filters:{pfiltro:'ruta.zona_ruta',type:'numeric'},
				id_grupo:1,
				grid:true,
				form:true
		},
		
		{
			config: {
				name: 'id_municipio',
				fieldLabel: 'id_municipio',
				allowBlank: true,
				emptyText: 'Elija una opción...',
				store: new Ext.data.JsonStore({
					url: '../../sis_factur/control/Ruta/listarMunicipio',
					id: 'id_lugar',
					root: 'datos',
					sortInfo: {
						field: 'nombre',
						direction: 'ASC'
					},
					totalProperty: 'total',
					fields: ['id_lugar', 'nombre', 'codigo'],
					remoteSort: true,
					baseParams: {par_filtro: 't.nombre#t.codigo'}
				}),
				valueField: 'id_lugar',
				displayField: 'nombre',
				gdisplayField: 'nombre',
				hiddenName: 'id_municipio',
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
					return String.format('{0}', record.data['nombre']);
				}
			},
			type: 'ComboBox',
			id_grupo: 0,
			filters: {pfiltro: 'movtip.nombre',type: 'string'},
			grid: true,
			form: true
		},
		
		{
			config: {
				name: 'id_zona',
				fieldLabel: 'id_zona',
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
					baseParams: {par_filtro: 'movtip.nombre#movtip.codigo'}
				}),
				valueField: 'id_',
				displayField: 'nombre',
				gdisplayField: 'desc_',
				hiddenName: 'id_zona',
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
			filters: {pfiltro: 'movtip.nombre',type: 'string'},
			grid: true,
			form: true
		},
		
		{
			config:{
				name: 'fecha_anterior',
				fieldLabel: 'fecha_anterior',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
							format: 'd/m/Y', 
							renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
			},
				type:'DateField',
				filters:{pfiltro:'ruta.fecha_anterior',type:'date'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'fecha_lectura',
				fieldLabel: 'fecha_lectura',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
							format: 'd/m/Y', 
							renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
			},
				type:'DateField',
				filters:{pfiltro:'ruta.fecha_lectura',type:'date'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'fecha_proxmed',
				fieldLabel: 'fecha_proxmed',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
							format: 'd/m/Y', 
							renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
			},
				type:'DateField',
				filters:{pfiltro:'ruta.fecha_proxmed',type:'date'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config: {
				name: 'id_funcionario',
				fieldLabel: 'id_funcionario',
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
					baseParams: {par_filtro: 'movtip.nombre#movtip.codigo'}
				}),
				valueField: 'id_',
				displayField: 'nombre',
				gdisplayField: 'desc_',
				hiddenName: 'id_funcionario',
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
			filters: {pfiltro: 'movtip.nombre',type: 'string'},
			grid: false,
			form: false
		},
		
		
		{
			config:{
				name: 'fecha_proxemi',
				fieldLabel: 'fecha_proxemi',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
							format: 'd/m/Y', 
							renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
			},
				type:'DateField',
				filters:{pfiltro:'ruta.fecha_proxemi',type:'date'},
				id_grupo:1,
				grid:true,
				form:true
		},
		
		
		{
			config:{
				name: 'fecha_factura',
				fieldLabel: 'fecha_factura',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
							format: 'd/m/Y', 
							renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
			},
				type:'DateField',
				filters:{pfiltro:'ruta.fecha_factura',type:'date'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'fecha_vence',
				fieldLabel: 'fecha_vence',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
							format: 'd/m/Y', 
							renderer:function (value,p,record){return value?value.dateFormat('d/m/Y'):''}
			},
				type:'DateField',
				filters:{pfiltro:'ruta.fecha_vence',type:'date'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'sw_proceso',
				fieldLabel: 'sw_proceso',
				allowBlank: false,
				anchor: '80%',
				gwidth: 100,
				maxLength:2
			},
				type:'TextField',
				filters:{pfiltro:'ruta.sw_proceso',type:'string'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'sin_lectura',
				fieldLabel: 'sin_lectura',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
				maxLength:4
			},
				type:'NumberField',
				filters:{pfiltro:'ruta.sin_lectura',type:'numeric'},
				id_grupo:1,
				grid:true,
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
				filters:{pfiltro:'ruta.estado_reg',type:'string'},
				id_grupo:1,
				grid:true,
				form:false
		},
		{
			config:{
				name: 'maximo_clientes',
				fieldLabel: 'maximo_clientes',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
				maxLength:4
			},
				type:'NumberField',
				filters:{pfiltro:'ruta.maximo_clientes',type:'numeric'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'sw_debito_fiscal',
				fieldLabel: 'sw_debito_fiscal',
				allowBlank: false,
				anchor: '80%',
				gwidth: 100,
				maxLength:2
			},
				type:'TextField',
				filters:{pfiltro:'ruta.sw_debito_fiscal',type:'string'},
				id_grupo:1,
				grid:true,
				form:true
		},
		{
			config:{
				name: 'id_usuario_ai',
				fieldLabel: '',
				allowBlank: true,
				anchor: '80%',
				gwidth: 100,
				maxLength:4
			},
				type:'Field',
				filters:{pfiltro:'ruta.id_usuario_ai',type:'numeric'},
				id_grupo:1,
				grid:false,
				form:false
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
				filters:{pfiltro:'ruta.fecha_reg',type:'date'},
				id_grupo:1,
				grid:true,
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
				filters:{pfiltro:'ruta.usuario_ai',type:'string'},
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
				filters:{pfiltro:'ruta.fecha_mod',type:'date'},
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
		}
	],
	tam_pag:50,	
	title:'Rutas',
	ActSave:'../../sis_factur/control/Ruta/insertarRuta',
	ActDel:'../../sis_factur/control/Ruta/eliminarRuta',
	ActList:'../../sis_factur/control/Ruta/listarRuta',
	id_store:'id_ruta',
	fields: [
		{name:'id_ruta', type: 'numeric'},
		{name:'fecha_proxmed', type: 'date',dateFormat:'Y-m-d'},
		{name:'id_municipio', type: 'numeric'},
		{name:'clientes', type: 'numeric'},
		{name:'fecha_lectura', type: 'date',dateFormat:'Y-m-d'},
		{name:'id_funcionario', type: 'numeric'},
		{name:'fecha_anterior', type: 'date',dateFormat:'Y-m-d'},
		{name:'zona_ruta', type: 'numeric'},
		{name:'id_zona', type: 'numeric'},
		{name:'desc_ruta', type: 'string'},
		{name:'fecha_proxemi', type: 'date',dateFormat:'Y-m-d'},
		{name:'id_param', type: 'numeric'},
		{name:'cod_ruta', type: 'string'},
		{name:'fecha_factura', type: 'date',dateFormat:'Y-m-d'},
		{name:'fecha_vence', type: 'date',dateFormat:'Y-m-d'},
		{name:'sw_proceso', type: 'string'},
		{name:'sin_lectura', type: 'numeric'},
		{name:'estado_reg', type: 'string'},
		{name:'maximo_clientes', type: 'numeric'},
		{name:'sw_debito_fiscal', type: 'string'},
		{name:'id_usuario_ai', type: 'numeric'},
		{name:'id_usuario_reg', type: 'numeric'},
		{name:'fecha_reg', type: 'date',dateFormat:'Y-m-d H:i:s.u'},
		{name:'usuario_ai', type: 'string'},
		{name:'fecha_mod', type: 'date',dateFormat:'Y-m-d H:i:s.u'},
		{name:'id_usuario_mod', type: 'numeric'},
		{name:'usr_reg', type: 'string'},
		{name:'usr_mod', type: 'string'},
		
	],
	sortInfo:{
		field: 'id_ruta',
		direction: 'ASC'
	},
	bdel:true,
	bsave:true,
	/*
	activarRutas: function () {
		// Obtención de datos de item seleccionado en tabla
		var rec = this.sm.getSelected();
		if (!rec) {
			Ext.Msg.alert('Atención', 'Por favor seleccione una ruta de la lista primero.');
			return;
		}
		
		// Crear o reutilizar la ventana del formulario
		if (!this.winActivarRuta) {
			
			// Objeto de configuración común para posponer la validación hasta el Submit
			var configFecha = {
				xtype: 'datefield',
				format: 'd/m/Y',
				allowBlank: false,
				anchor: '100%',
				validateOnBlur: false,   // Evita que se marque rojo al salir del campo
				validationEvent: false   // Evita que se valide al escribir o interactuar
			};

			this.formActivarRuta = new Ext.form.FormPanel({
				border: false,
				bodyStyle: 'padding:10px;',
				labelWidth: 130,
				autoScroll: true,
				items: [
					{
						xtype: 'hidden',
						name: 'id_ruta'
					},
					Ext.apply({ fieldLabel: 'Fecha Lectura', name: 'fecha_lectura' }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Vencimiento', name: 'fecha_vence' }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Factura', name: 'fecha_factura' }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Próx. Medición', name: 'fecha_proxmed' }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Próx. Emisión', name: 'fecha_proxemi' }, configFecha)
				]
			});

			this.winActivarRuta = new Ext.Window({
				title: 'Activar Lecturación de Ruta',
				collapsible: false,
				maximizable: false,
				width: 450,
				height: 400,
				minWidth: 300,
				minHeight: 300,
				layout: 'fit',
				plain: true,
				bodyStyle: 'padding:5px;',
				buttonAlign: 'center',
				items: this.formActivarRuta,
				modal: true,
				closeAction: 'hide',
				buttons: [{
					text: 'Guardar / Activar',
					handler: this.guardarActivarRuta,
					scope: this
				}, {
					text: 'Cancelar',
					handler: function () {
						this.winActivarRuta.hide();
					},
					scope: this
				}]
			});
		}

		// Mostrar ventana y limpiar estados previos
		this.winActivarRuta.show();
		var form = this.formActivarRuta.getForm();
		form.reset();
		form.loadRecord(rec);
		form.clearInvalid(); // Remueve cualquier borde rojo que haya quedado activo
	},
	*/
	activarRutas: function () {
		var rec = this.sm.getSelected();
		if (!rec) {
			Ext.Msg.alert('Atención', 'Por favor seleccione una ruta de la lista primero.');
			return;
		}
		
		if (!this.winActivarRuta) {
			var configFecha = {
				xtype: 'datefield',
				format: 'd/m/Y',
				allowBlank: false,
				anchor: '100%',
				validateOnBlur: false,
				validationEvent: false
			};

			this.formActivarRuta = new Ext.form.FormPanel({
				border: false,
				bodyStyle: 'padding:10px;',
				labelWidth: 130,
				autoScroll: true,
				items: [
					{
						xtype: 'hidden',
						name: 'id_ruta'
					},
					Ext.apply({ fieldLabel: 'Fecha Lectura', name: 'fecha_lectura', id: 'fecha_lectura_' + this.idContenedor }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Vencimiento', name: 'fecha_vence' }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Factura', name: 'fecha_factura', id: 'fecha_factura_' + this.idContenedor }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Próx. Medición', name: 'fecha_proxmed', id: 'fecha_proxmed_' + this.idContenedor }, configFecha),
					Ext.apply({ fieldLabel: 'Fecha Próx. Emisión', name: 'fecha_proxemi', id: 'fecha_proxemi_' + this.idContenedor }, configFecha)
				]
			});

			// -----------------------------------------------------------------
			// LOGICA AUTO-CALCULO (+1 MES) VIA EVENTOS ExtJS
			// -----------------------------------------------------------------
			var form = this.formActivarRuta.getForm();

			// 1. Evento para fecha_lectura -> fecha_proxmed (+1 mes)
			var fLectura = form.findField('fecha_lectura');
			var fProxmed = form.findField('fecha_proxmed');

			fLectura.on('select', function (combo, date) {
				if (Ext.isDate(date)) {
					// Utiliza la libreria Nativa de ExtJS para sumar 1 mes
					var nuevaFecha = date.add(Date.MONTH, 1); 
					fProxmed.setValue(nuevaFecha);
				}
			}, this);

			// 2. Evento para fecha_factura -> fecha_proxemi (+1 mes)
			var fFactura = form.findField('fecha_factura');
			var fProxemi = form.findField('fecha_proxemi');

			fFactura.on('select', function (combo, date) {
				if (Ext.isDate(date)) {
					var nuevaFecha = date.add(Date.MONTH, 1);
					fProxemi.setValue(nuevaFecha);
				}
			}, this);
			// -----------------------------------------------------------------

			this.winActivarRuta = new Ext.Window({
				title: 'Activar Lecturación de Ruta',
				collapsible: false,
				maximizable: false,
				width: 450,
				height: 400,
				minWidth: 300,
				minHeight: 300,
				layout: 'fit',
				plain: true,
				bodyStyle: 'padding:5px;',
				buttonAlign: 'center',
				items: this.formActivarRuta,
				modal: true,
				closeAction: 'hide',
				buttons: [{
					text: 'Guardar / Activar',
					handler: this.guardarActivarRuta,
					scope: this
				}, {
					text: 'Cancelar',
					handler: function () {
						this.winActivarRuta.hide();
					},
					scope: this
				}]
			});
		}

		this.winActivarRuta.show();
		var form = this.formActivarRuta.getForm();
		form.reset();
		form.loadRecord(rec);
		form.clearInvalid();
	},
	guardarActivarRuta: function () {
        var form = this.formActivarRuta.getForm();

        if (form.isValid()) {
            // -----------------------------------------------------------------
            // VALIDACIÓN DE COHERENCIA DE FECHAS EN EL EVENTO GUARDAR
            // -----------------------------------------------------------------
            var values = form.getValues();

            // ExtJS Parse Date según el formato 'd/m/Y' utilizado en los campos
            var fLectura = Date.parseDate(values.fecha_lectura, 'd/m/Y');
            var fVence = Date.parseDate(values.fecha_vence, 'd/m/Y');
            var fFactura = Date.parseDate(values.fecha_factura, 'd/m/Y');
            var fProxmed = Date.parseDate(values.fecha_proxmed, 'd/m/Y');
            var fProxemi = Date.parseDate(values.fecha_proxemi, 'd/m/Y');
			vardump(fLectura);
			var_dump(fProxmed);
			var_dump(fFactura);
			var_dump(fProxemi); 
			exit();
            // 1. La fecha de vencimiento debe ser posterior o igual a la fecha de emisión/factura
            if (fVence < fFactura) {
                Ext.Msg.alert('Atención', 'La **Fecha de Vencimiento** no puede ser anterior a la **Fecha de Factura**.');
                return;
            }

            // 2. La próxima medición debe ser posterior a la lectura actual
            if (fProxmed <= fLectura) {
                Ext.Msg.alert('Atención', 'La **Fecha Próx. Medición** debe ser posterior a la **Fecha Lectura**.');
                return;
            }

            // 3. La próxima emisión debe ser posterior a la factura actual
            if (fProxemi <= fFactura) {
                Ext.Msg.alert('Atención', 'La **Fecha Próx. Emisión** debe ser posterior a la **Fecha Factura**.');
                return;
            }
            // -----------------------------------------------------------------

            Phx.CP.loadingShow();
            
            Ext.Ajax.request({
                url: '../../sis_factur/control/Ruta/activarLecturacion',
                params: form.getValues(),
                
                // Usamos 'callback' en lugar de separarlo en success/failure.
                // Esto captura la respuesta independientemente del estado HTTP o de PXP.
                callback: function (options, success, response) {
                    Phx.CP.loadingHide();

                    // 1. Ocultar SIEMPRE la ventana emergente primero
                    if (this.winActivarRuta) {
                        this.winActivarRuta.hide();
                    }

                    var mensajeLimpio = 'La ruta elegida ya fue validada o activada anteriormente.';
                    var esError = false;

                    // 2. Analizar la respuesta del servidor
                    if (response && response.responseText) {
                        try {
                            var reg = Ext.util.JSON.decode(Ext.util.Format.trim(response.responseText));
                            
                            // Si PXP marca un error o la transacción falló
                            if (!success || (reg.ROOT && reg.ROOT.error)) {
                                esError = true;
                                if (reg.ROOT && reg.ROOT.detalle && reg.ROOT.detalle.mensaje) {
                                    mensajeLimpio = reg.ROOT.detalle.mensaje;
                                }
                            }
                        } catch (e) {
                            esError = true;
                            mensajeLimpio = 'Error al procesar la respuesta del servidor.';
                        }
                    } else {
                        esError = true;
                    }

                    // 3. Mostrar la alerta según el resultado
                    if (esError) {
                        Ext.Msg.show({
                            title: 'Atención',
                            msg: mensajeLimpio,
                            buttons: Ext.Msg.OK,
                            icon: Ext.Msg.WARNING
                        });
                    } else {
                        // Si todo fue exitoso, recargar la grilla
                        if (typeof this.reload === 'function') {
                            this.reload();
                        } else if (typeof this.onButtonAct === 'function') {
                            this.onButtonAct();
                        }
                    }
                },
                
                timeout: this.timeout,
                scope: this
            });
        } else {
            Ext.Msg.alert('Atención', 'Por favor complete todos los campos requeridos antes de continuar.');
        }
    },
	tabsouth : [{
			url : '../../../sis_factur/vista/proce_lectura/ProceLectura.php',
			title : 'Proce Lectura',
			//width:'50%',
			height : '50%',
			cls : 'ProceLectura'

		}
	]
})
</script>
		
		