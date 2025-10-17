create database Supermercados;

use Supermercados;
create table clientes(
idCliente int PRIMARY KEY AUTO_INCREMENT, 
nombre varchar(15) NOT NULL,
correo varchar(20) unique,
genero enum('Femenino', 'Masculino', 'Otro') default 'Otro',
fechaRegistro datetime DEFAULT CURRENT_TIMESTAMP,
activo boolean default true,
edad int check(edad >= 18)
);

alter table clientes
add column responsableVenta varchar(25) default "Daniel Orozco";

use Supermercados;
create table pedidos(
	idPedido int primary key auto_increment,
    idCliente int,
    fecha datetime default current_timestamp,
    total double(8,2),
    foreign key (idCliente) references clientes(idCliente)
);