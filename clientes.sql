SELECT * FROM supermercados.clientes;

insert into clientes(nombre, correo, edad) 
	values	('jose','jose@yahoo.com' ,20),
			('Tulio', 'tulio.pepito', 54);
            
alter table clientes
modify column responsableVenta varchar(25) default "Justin Paladines";

insert into clientes(nombre, correo, edad) 
	value	('luisa','jl@yahoo.com' ,20);
    
truncate table clientes;
SELECT * FROM clientes;