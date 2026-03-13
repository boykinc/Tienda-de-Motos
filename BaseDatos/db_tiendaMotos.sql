create database if not exists moto_ecommerce;

-- elimina una bd si en caso no exista
-- drop database if exists moto_ecommerce;

use moto_ecommerce;

#Table Usurio
create table usuario(
id_usuario int auto_increment primary key,
nombre varchar(100) not null,
email varchar(50)not null unique,
contra varchar(100) not null,
activo varchar(1) default 'A' check (activo in ('A','I'))
);

#Table Monedero
create table monedero(
id_monedero int auto_increment primary key,
id_usuario int unique,
saldo decimal(10,2) Default 0,
FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

#Table Rol
create table rol(
id_rol int auto_increment primary key,
nombre varchar(50) not null
);


#Table Rol_usuario
create table rol_usuario(
id_rol int,
id_usuario int,
PRIMARY KEY(id_rol,id_usuario),
FOREIGN KEY(id_rol) REFERENCES rol(id_rol),
FOREIGN KEY(id_usuario) REFERENCES usuario(id_usuario)
);

#Table categoria
create table categoria(
id_categoria int auto_increment primary key,
nombre varchar(50) not null,
descripcion varchar(50) null
);

#Table producto
create table producto(
id_producto int auto_increment primary key,
nombre varchar(50) not null,
descripcion varchar(50) not null,
precio decimal(10,2) not null,
stock int not null,
id_categoria int ,
FOREIGN KEY(id_categoria) REFERENCES categoria(id_categoria)
);

#Table img_produc
create table img_produ(
id_imgProduc int auto_increment primary key,
url varchar(100) null,
id_producto int,
FOREIGN KEY(id_producto) REFERENCES producto(id_producto)
);

#Table carrito
create table carrito(
id_carrito int auto_increment primary key,
id_usuario int UNIQUE,
FOREIGN KEY(id_usuario) REFERENCES usuario(id_usuario)
);

#Table carrito_items
create table carrito_items(
id_carritems int auto_increment primary key,
id_carrito int,
id_producto int,
cantidad int not null,
FOREIGN KEY(id_carrito) REFERENCES carrito(id_carrito),
FOREIGN KEY(id_producto) REFERENCES producto(id_producto)
);

#Table orden
create table orden(
id_orden int auto_increment primary key,
id_usuario int,
fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP ,
total decimal(10,2) not null,
estado VARCHAR(20) DEFAULT 'Proceso' CHECK (estado IN ('Devuelto','Proceso','Entregado')),
FOREIGN KEY(id_usuario) REFERENCES usuario(id_usuario)
);

#Table orden_items
create table orden_items(
id_ordenItem int auto_increment primary key,
id_orden int,
id_producto int,
cantidad int not null,
precio decimal(10,2) not null,
FOREIGN KEY(id_orden) REFERENCES orden(id_orden),
FOREIGN KEY(id_producto) REFERENCES producto(id_producto)
);


#Table boleta
create table boleta(
id_boleta int auto_increment primary key,
id_orden int,
codigo varchar(10),
fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(id_orden) REFERENCES orden(id_orden)
);

#Insertamos registros
insert into rol(nombre) values
('ROLE_ADMIN'),
('ROLE_USER');

#Insertamos registros a la tabla categorias
insert into categoria(nombre,descripcion) values
('Motos', 'Motos para recorrer la ciudad'),
('Cascos', 'Cascos asegurados para mayor seguridad'),
('Accesorios', 'Accesorios para decorar la moto');


