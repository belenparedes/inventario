-- Eliminar tablas si existen
drop table if exists unidad_de_medida;
drop table if exists categoria_unidad_de_medida;
drop table if exists categorias;
drop table if exists productos;
drop table if exists tipo_documento;
drop table if exists proveedor;
drop table if exists estados_pedido;
drop table if exists cabecera_pedido;
drop table if exists detalle_pedido;
drop table if exists historial_stock;
drop table if exists cabecera_venta;
drop table if exists detalle_venta;

-- Crear tabla categorias
create table categorias(
    codigo_cat serial not null,
    nombre varchar(100) not null,
    categoria_padre int,
    constraint categorias_pk primary key (codigo_cat),
    constraint categorias_fk foreign key (categoria_padre)
        references categorias (codigo_cat)
);

-- Crear tabla categoria_unidad_de_medida
create table categoria_unidad_de_medida(
    codigo_udm char(2) not null,
    nombre varchar(100) not null,
    constraint categorias_udm_pk primary key (codigo_udm)
);

-- Crear tabla unidad_de_medida
create table unidad_de_medida(
    codigo char(2) not null,
    nombre_udm varchar(100) not null, 
    descripcion varchar(100) not null,
    categoria_udm char(2) not null,
    constraint categoria_UDM_pk primary key (codigo),
    constraint categoria_UDM_fk foreign key (categoria_udm)
        references categoria_unidad_de_medida (codigo_udm)
);

-- Crear tabla productos
create table productos(
    codigo serial not null,
    nombre_prod varchar(100) not null, 
    UDM varchar(10) not null,
    precio_venta money not null,
    tiene_iva boolean not null,
    coste money not null,
    codigo_categorias int not null,
    stock int not null,
    
    constraint productos_pk primary key (codigo),
    constraint categorias_fk foreign key (codigo_categorias)
        references categorias (codigo_cat)
);
-- crear tabla tipo de documento
create table tipo_documento(
	codigo char(1) not null,
	descripcion varchar(20) not null,
	
	constraint tipo_documento_pk primary key (codigo)
	
);
-- crear tabla proveedor
create table proveedor(
	identificador varchar(20) not null,
	tipo_documento char(1) not null,
	nombre varchar(100) not null, 
	telefono varchar(10) not null,
	correo varchar(20) not null,
	direccion varchar(100) not null,
	constraint identificador_pk primary key (identificador),
	constraint codigo_fk foreign key (tipo_documento)
	references tipo_documento(codigo)	
);
-- crear tabla estado de pedido
create table estados_pedido(
	codigo char(1) not null,
	descripcion varchar(20) not null,
	
	constraint estado_pedido_pk primary key (codigo)
	
);
--crear tabla cabecera pedido
create table cabecera_pedido(
	numero serial not null,
	proveedor varchar(20) not null,
	fecha date not null,
	estado char(1) not null,
    constraint codigo_cabecera_pk primary key (numero),
	constraint codigo_proveedor_fk foreign key (proveedor)
	references proveedor(identificador)
);
-- crear tabla detalle de pedido
create table detalle_pedido(
	codigo serial not null,
	cabecera_pedido int not null,
	producto int not null,
	cantidad_solicitada int not null,
	subtotal money not null,
	cantidad_recibida int not null,
	
	constraint detalle_pedido_pk primary key (codigo),
	constraint cabecera_pedido_fk foreign key (cabecera_pedido)
	references cabecera_pedido(numero),
	constraint codigo_peoducto_fk foreign key (producto)
	references productos(codigo)
);
-- crear tabla historial stock
create table historial_stock(
	codigo_stock serial not null,
	fecha TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()  not null,
	referencia varchar(100) not null,
	producto int not null,
	cantidad int not null,
	
	constraint historial_stock_pk primary key (codigo_stock),
	constraint codigo_producto_fk foreign key (producto)
	references productos(codigo)
);
-- crear tabla cabecera ventas 
create table cabecera_venta(
	codigo serial not null,
	fecha TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()  not null,
	total_sin_iva money not null,
	iva money not null,
	total money not null,
	
	constraint cabecera_venta_pk primary key (codigo)
);
-- crear tabla detalle de venta
create table detalle_venta(
	codigo serial not null,
	cabecera_ventas int not null,
	producto int not null, 
	cantidad int not null,
	precio_venta money not null,
	subtotal money not null,
	subtotal_con_iva money not null,
	
	constraint detalle_venta_pk primary key (codigo),
	constraint cabecera_venta_fk foreign key (cabecera_ventas)
	references cabecera_venta(codigo),
	constraint codigo_producto_fk foreign key (producto)
	references productos(codigo)
	
);
-- Insertar datos en categorias
insert into categorias(nombre,categoria_padre) values('materia prima',null);
insert into categorias(nombre,categoria_padre) values('proteina',1);
insert into categorias(nombre,categoria_padre) values('salsas',1);
insert into categorias(nombre,categoria_padre) values('punto de venta',null);
insert into categorias(nombre,categoria_padre) values('bebidas',4);
insert into categorias(nombre,categoria_padre) values('con alcohol',5);
insert into categorias(nombre,categoria_padre) values('sin alcohol',5);

-- Insertar datos en categoria_unidad_de_medida
insert into categoria_unidad_de_medida(codigo_udm,nombre) values('U','Unidades');
insert into categoria_unidad_de_medida(codigo_udm,nombre) values('V','Volumen');
insert into categoria_unidad_de_medida(codigo_udm,nombre) values('P','Peso');

-- Insertar datos en unidad_de_medida
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('ml','ml','mililitros','V');
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('l','l','litros','V');
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('u','u','unidades','U');
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('d','d','docenas','U');
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('g','g','gramos','P');
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('kg','kg','kilogramos','P');
insert into unidad_de_medida(codigo,nombre_udm,descripcion,categoria_udm)
values('lb','lb','libras','P');

-- Insertar datos en productos
insert into  productos(nombre_prod,UDM,precio_venta,tiene_iva,coste,codigo_categorias,stock)
values('coca cola pequena','u',0.5804,true,0.3729,'7',105);
insert into  productos(nombre_prod,UDM,precio_venta,tiene_iva,coste,codigo_categorias,stock)
values('salsa de tomate','kg',0.95,true,0.8736,'3',0);
insert into  productos(nombre_prod,UDM,precio_venta,tiene_iva,coste,codigo_categorias,stock)
values('mostaza','kg',0.95,true,0.89,'3',0);
insert into  productos(nombre_prod,UDM,precio_venta,tiene_iva,coste,codigo_categorias,stock)
values('Fuze tea','u',0.8,true,0.7,'3',49);

-- insertar datos en tipo de documento
insert into  tipo_documento(codigo,descripcion)
values('C','Cedula');
insert into  tipo_documento(codigo,descripcion)
values('R','RUC');

-- inserdar datos proveedor
insert into proveedor(identificador,tipo_documento,nombre,telefono,correo,direccion)
values ('1792285747','C','Santiago Mosquera','0985741254','hola@gmail.com','cumayork');
insert into proveedor(identificador,tipo_documento,nombre,telefono,correo,direccion)
values ('1850287424001','R','SNACKS SA','0985741254','hola@gmail.com','La Tola');
-- insertar datos en estado de pedido
insert into  estados_pedido(codigo,descripcion)
values('S','Solucitado');
insert into  estados_pedido(codigo,descripcion)
values('R','Recibido');
-- insertar datos en cabecera de pedido
insert into  cabecera_pedido(proveedor,fecha,estado)
values ('1792285747','22/11/2025','R');
insert into  cabecera_pedido(proveedor,fecha,estado)
values ('1792285747','22/11/2025','R');
-- insertar datos en tabla detalle de pedido
insert into  detalle_pedido(cabecera_pedido,producto,cantidad_solicitada,subtotal,cantidad_recibida)
values(1,1,100,37.29,100);
insert into  detalle_pedido(cabecera_pedido,producto,cantidad_solicitada,subtotal,cantidad_recibida)
values(1,4,50,11.08,50);
insert into  detalle_pedido(cabecera_pedido,producto,cantidad_solicitada,subtotal,cantidad_recibida)
values(2,1,10,3.73,10);
-- insertar datos hiatorial stock
insert into  historial_stock(referencia,producto,cantidad)
values('pedido1',1,100);
insert into  historial_stock(referencia,producto,cantidad)
values('pedido1',4,50);
insert into  historial_stock(referencia,producto,cantidad)
values('pedido2',1,10);
insert into  historial_stock(referencia,producto,cantidad)
values('venta1',1,-5);
insert into  historial_stock(referencia,producto,cantidad)
values('venta1',4,-1);
-- insertar datos en cabecera ventas 
insert into  cabecera_venta(total_sin_iva,iva,total)
values(3.26,0.39,3.65);
-- insertar datos detalle de venta
insert into  detalle_venta(cabecera_ventas,producto,cantidad,precio_venta,subtotal,subtotal_con_iva)
values(1,1,5,0.58,2.9,3.25);
insert into  detalle_venta(cabecera_ventas,producto,cantidad,precio_venta,subtotal,subtotal_con_iva)
values(1,4,1,0.36,0.36,0.4);
