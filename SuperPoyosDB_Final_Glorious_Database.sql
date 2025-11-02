
/* Tabla 1 */
create table Empresa(
codigo_empresa int auto_increment primary key not null,
nombre_empresa varchar(100) not null,
calle_empresa varchar(100) not null,
ciudad_empresa varchar(100) not null,
estado_empresa varchar(100) not null,
codigo_postal int not null,
correo_electronico varchar(50) not null,
numero_telefono int not null,
url_empresa varchar(50) not null
);

/* Tabla 2 */
create table Usuario(
codigo_usuario int auto_increment primary key not null,
contrasena_usuario varchar(50) not null,
dni_usuario varchar(8) not null, 
fecha_registro_usuario date not null,
correo_usuario varchar(100) not null,
genero_usuario varchar(15) not null,
nombre_usuario varchar(100) not null, 
apellido_usuario varchar(100) not null,
calle_usuario varchar(100) not null,
ciudad_usuario varchar(100) not null,
estado_usuario varchar(50) not null,
telefono_usuario char(15) not null
);

/* Tabla 3 */
create table tipo_empleado(
  codigo_cargo int primary key auto_increment not null,
  tipo_empleado varchar(50) not null UNIQUE,
  descripcion varchar(200) not null,
  estado_empleado varchar(20) not null
);

/* Tabla 4 */
create table Empleado(
codigo_empleado int auto_increment primary key not null,
codigo_usuario int not null,
codigo_empresa int not null,
salario decimal not null,
codigo_postal_empleado varchar(100) not null,
codigo_cargo int not null,
foreign key (codigo_usuario) references Usuario(codigo_usuario),
foreign key (codigo_empresa) references Empresa(codigo_empresa),
foreign key (codigo_cargo) references tipo_empleado(codigo_cargo)
);


/* Tabla 5 */
create table Cliente(
codigo_cliente int auto_increment primary key not null,
codigo_usuario INT NOT NULL,
estado_cliente varchar(100) not null,
FOREIGN KEY (codigo_usuario) REFERENCES Usuario(codigo_usuario)
);


/* Tabla 6 */
create table descuento_cliente(
codigo_descuento int primary key not null,
descuento decimal not null,
descripcion varchar(50) not null
);
select * from descuento_cliente;


/* Tabla 7 */
create table tipo_cliente(
codigo_cliente int auto_increment not null primary key,
tipo_cliente varchar(100) not null unique,
codigo_descuento int not null,
descripcion varchar(200) not null,
foreign key (codigo_descuento) references descuento_cliente(codigo_descuento),
foreign key (codigo_cliente) references Cliente(codigo_cliente)
);


/* Tabla 8 */
create table Orden(
codigo_orden int auto_increment not null primary key,
codigo_empleado int not null,
codigo_cliente int not null,
fecha_orden date not null,
descripcion varchar(100) not null,
total_pagar decimal not null,
foreign key (codigo_empleado) references Empleado (codigo_empleado),
foreign key (codigo_cliente) references Cliente (codigo_cliente)
);


/* Tabla 9 */
create table Proveedor(
codigo_proveedor int auto_increment not null primary key,
nombre_companya varchar(50) not null,
nombre_contacto varchar(25) not null,
numero_contacto int not null,
calle_proveedor varchar(100) not null,
ciudad_proveedor varchar(100) not null,
estado_proveedor varchar(100) not null,
url_proveedor varchar(50) not null
);

/* Tabla 10 */
create table categoria_producto(
codigo_categoria int auto_increment not null primary key,
nombre_categoria varchar(25) not null,
descripcion varchar(50) not null,
calidad varchar(25) not null
);


/* Tabla 11 */
create table Producto(
codigo_producto int auto_increment not null primary key,
codigo_proveedor int not null,
codigo_categoria int not null,
nombre_producto varchar(50) not null,
precio_unitario decimal(10, 2) not null,
stock_inicial int not null,
stock_actual int not null,
foreign key (codigo_proveedor) references Proveedor(codigo_proveedor),
foreign key (codigo_categoria) references categoria_producto(codigo_categoria)
);


/* Tabla 12 */
create table detalle_orden(
codigo_orden int auto_increment not null,
codigo_producto int not null,
precio_unitario decimal not null,
cantidad int not null,
descuento int not null,
primary key (codigo_orden, codigo_producto),
foreign key(codigo_orden) references Orden(codigo_orden),
foreign key(codigo_producto) references Producto(codigo_producto),
foreign key(descuento) references descuento_cliente(codigo_descuento)
);


/* Tabla 13 */
create table Boleta (
codigo_boleta int auto_increment not null primary key,
codigo_cliente int not null,
codigo_empleado int not null,
fecha_emision date not null,
total_pagar decimal not null,
foreign key (codigo_cliente) references Cliente(codigo_cliente),
foreign key (codigo_empleado) references Empleado(codigo_empleado)
);


/* Tabla 14 */
create table detalle_boleta (
codigo_boleta int auto_increment not null,
codigo_producto int not null,
precio_unitario decimal not null,
cantidad int not null,
descuento int not null,
primary key (codigo_boleta, codigo_producto),
foreign key (codigo_boleta) references Boleta(codigo_boleta),
foreign key (codigo_producto) references Producto(codigo_producto),
foreign key (descuento) references descuento_cliente(codigo_descuento)
);
/*2*/
/* Tabla 15 */
create table Factura (
codigo_factura int auto_increment primary key not null,
codigo_cliente int not null,
codigo_empleado int not null,
fecha_emision date not null,
total_pagar decimal not null,
foreign key (codigo_cliente) references Cliente(codigo_cliente),
foreign key (codigo_empleado) references Empleado(codigo_empleado)
);


/* Tabla 16 */
create table detalle_factura (
codigo_factura int auto_increment not null,
codigo_producto int not null,
precio_unitario decimal not null,
cantidad int not null,
descuento int not null,
primary key (codigo_factura, codigo_producto),
foreign key (codigo_factura) references Factura(codigo_factura),
foreign key (codigo_producto) references Producto(codigo_producto),
foreign key (descuento) references descuento_cliente(codigo_descuento)
);


-- Tabla PROVEEDOR: Número de contacto UNICO
ALTER TABLE Proveedor 
ADD CONSTRAINT UQ_PROVEEDOR_NUMERO_CONTACTO UNIQUE(numero_contacto);

-- Tabla Usuario: Restricción CHECK para el género (M o F)
ALTER TABLE Usuario 
ADD CONSTRAINT CH_USUARIO_GENERO_USUARIO CHECK(genero_usuario = 'M' OR genero_usuario = 'F');

-- Tabla EMPRESA: Correo electrónico debe ser único
ALTER TABLE Empresa 
ADD CONSTRAINT UQ_EMPRESA_CORREO_ELECTRONICO UNIQUE(correo_electronico);

-- Tabla EMPLEADO: Número de empleado debe ser único
ALTER TABLE Usuario 
ADD CONSTRAINT UQ_Usuario_TELEFONO_USUARIO UNIQUE(telefono_usuario);

-- Tabla CATEGORIA_PRODUCTO: Calidad debe ser un valor específico
ALTER TABLE categoria_producto 
ADD CONSTRAINT CH_CATEGORIA_PRODUCTO_CALIDAD CHECK(calidad IN ('Alta', 'Media', 'Baja'));

-- Tabla DETALLEORDEN: Descuento positivo y menor al precioUnitario
ALTER TABLE detalle_orden 
ADD CONSTRAINT CH_DETALLEORDEN_DESCUENTO CHECK(descuento >= 0 AND descuento <= precio_unitario);

-- Tabla DETALLE_BOLETA: Descuento positivo y menor al precioUnitario
ALTER TABLE detalle_boleta
ADD CONSTRAINT CH_DETALLE_BOLETA_DESCUENTO CHECK(descuento >= 0 AND descuento <= precio_unitario);

-- Tabla DETALLE_FACTURA: Descuento positivo y menor al precioUnitario
ALTER TABLE detalle_factura
ADD CONSTRAINT CH_DETALLE_FACTURA_DESCUENTO CHECK(descuento >= 0 AND descuento <= precio_unitario);

-- Tabla ORDEN: Total a pagar mayor a 0
ALTER TABLE Orden 
ADD CONSTRAINT CH_ORDEN_TOTAL_PAGAR CHECK(total_pagar > 0);

-- Tabla Boleta: Total a pagar mayor a 0
ALTER TABLE Boleta 
ADD CONSTRAINT CH_BOLETA_TOTAL_PAGAR CHECK(total_pagar > 0);

-- Tabla Factura: Total a pagar mayor a 0
ALTER TABLE Factura 
ADD CONSTRAINT CH_FACTURA_TOTAL_PAGAR CHECK(total_pagar > 0);

-- Diego gei

-- Datos Ingresados

-- Empresa
INSERT INTO Empresa (codigo_empresa, nombre_empresa, calle_empresa, ciudad_empresa, estado_empresa, codigo_postal, correo_electronico, numero_telefono, url_empresa) 
VALUES (1, 'SuperPoyos', 'Tingo María 1122', 'Breña', 'Lima', 12345, 'contacto@superpoyos.com', 123456789, 'www.superpoyos.com');

select * from Empresa;


-- Usuario
insert into Usuario (codigo_usuario, contrasena_usuario, dni_usuario, fecha_registro_usuario, correo_usuario, genero_usuario, nombre_usuario, apellido_usuario, calle_usuario, ciudad_usuario, estado_usuario, telefono_usuario)
values
(1, '12345', '74653548', '2002-06-19', 'jose@correo.com', 'M', 'José Carlos', 'Laberian Sánchez', 'Insurgentes 315', 'San Miguel', 'Lima', '989546860'),
(2, '86479', '76874123', '2003-02-03', 'diego@correo.com', 'M', 'Diego Antonio', 'Quipuzco Bernal', 'Dezeta 123', 'La Victoria', 'Lima', '987456321'),
(3, '23547', '62897412', '2004-03-04', 'alonso@correo.com', 'M', 'César Alonso', 'Vivas LLantoy', 'Gastronomia 321', 'Los Olivos', 'Lima', '999741852'),
(4, '98765', '75896456', '2000-05-26', 'ana@correo.com', 'F', 'Ana Sofía', 'Cueva Corzo', 'Insurgentes 316', 'San Miguel', 'Lima', '900258578'),
(5, '23579', '74123658', '2001-08-30', 'pedro@correo.com', 'M', 'Pedro', 'Gonzáles', 'Cerro 85', 'Puno', 'Puno', '980100125'),
(6, '63209', '76428913', '2002-09-15', 'juan@correo.com', 'M', 'Juan', 'Castillo', 'Jungla 03', 'Dumbo', 'Ollazo', '978451002'),
(7, '11010', '75321496', '2002-11-12', 'fernando@correo.com', 'M', 'Fernando Nicanor', 'Perez Romero', 'Infiernillo 28', 'Chistriz', 'Templo', '999852039'),
(8, '24533', '71598476', '1999-12-10', 'matthew@correo.com', 'M', 'Matthew Andre Edu', 'Querebalu Silva', 'Villa Dorada WoW', 'YonduMago', 'Azeroth', '984170205'),
(9, '92563', '77489651', '1998-10-24', 'jarod@correo.com', 'M', 'Jarod Vins04', 'Benites Gonzáles', 'Sage 23', 'Valo', 'Oreo', '9741231058'),
(10, '87412', '78965412', '1990-01-09', 'renzo@correo.com', 'M', 'Renzo Armando', 'Solano Piñas', 'Fabrica de Sueños 0-2', 'Apagón', 'U', '971954002'),
(11, '23689', '65478923', '2003-06-11', 'lucas@correo.com', 'M', 'Lucas Enrique', 'Martínez Velázquez', 'Alameda 150', 'Lima', 'Lima', '983256789'),
(12, '57392', '98523674', '2004-07-25', 'maria@correo.com', 'F', 'María Fernanda', 'Salazar Álvarez', 'Lima Norte 220', 'Comas', 'Lima', '982345678'),
(13, '86432', '45217836', '2000-02-18', 'roberto@correo.com', 'M', 'Roberto Carlos', 'Jiménez Lara', 'Santa Rosa 45', 'Miraflores', 'Lima', '987634521'),
(14, '97062', '67123450', '2002-04-29', 'ana2@correo.com', 'F', 'Ana Isabel', 'García Castro', 'Lima Sur 300', 'San Juan de Miraflores', 'Lima', '990128745'),
(15, '35892', '57423687', '2001-09-17', 'jorge@correo.com', 'M', 'Jorge Luis', 'Mendoza Luján', 'Fitzcarraldo 28', 'Breña', 'Lima', '975312684'),
(16, '43822', '61945377', '2003-08-21', 'paola@correo.com', 'F', 'Paola Renata', 'Torres Sánchez', 'Olímpica 12', 'San Isidro', 'Lima', '983904567'),
(17, '87214', '74219653', '2000-12-03', 'carlos@correo.com', 'M', 'Carlos Alberto', 'Ramírez López', 'Paseo Colón 100', 'Chorrillos', 'Lima', '986521234'),
(18, '65473', '78496251', '2002-10-15', 'felipe@correo.com', 'M', 'Felipe Javier', 'Vega Sánchez', 'La Castellana 400', 'Los Olivos', 'Lima', '979865432'),
(19, '24587', '59384270', '1999-03-08', 'lina@correo.com', 'F', 'Lina María', 'Pérez Rodríguez', 'Almirante Grau 10', 'Lima', 'Lima', '980654321'),
(20, '32975', '82390764', '2004-01-14', 'juanpablo@correo.com', 'M', 'Juan Pablo', 'Morales Gutiérrez', 'Las Palmas 33', 'Callao', 'Callao', '983274569'),
(21, '74389', '98273456', '2001-11-07', 'melissa@correo.com', 'F', 'Melissa Yvette', 'Gómez Salazar', 'Calle Real 21', 'Santiago de Surco', 'Lima', '987654321'),
(22, '43578', '73519462', '2000-05-22', 'andrea@correo.com', 'F', 'Andrea Carolina', 'Alvarado Espinoza', 'Calle Los Olivos 56', 'San Martín de Porres', 'Lima', '976543210');

select * from Usuario;


-- Tipo Empleado
insert into tipo_empleado (codigo_cargo, tipo_empleado, descripcion, estado_empleado)
values
(1, 'Repartidor', 'Encargado de realizar entregas a los clientes.', 'Activo'),
(2, 'Reponedor', 'Responsable de reponer productos en las estanterías.', 'Activo'),
(3, 'Almacenero', 'Encargado de la organización y gestión del inventario en el almacén.', 'Activo'),
(4, 'Inspector', 'Encargado de realizar inspecciones de calidad y seguridad en los productos.', 'Activo');

select * from tipo_empleado;


-- Empleado
insert into Empleado (codigo_usuario, codigo_empresa, salario, codigo_postal_empleado, codigo_cargo)
values
(11, 1, 2500.00, 'Lima Norte 150', 1),  -- Repartidor
(12, 1, 2200.00, 'Lima Norte 220', 1),  -- Repartidor
(13, 1, 2700.00, 'Miraflores 45', 1),   -- Repartidor
(14, 1, 2300.00, 'Lima Sur 300', 2),    -- Reponedor
(15, 1, 2400.00, 'Fitzcarraldo 28', 2),  -- Reponedor
(16, 1, 2600.00, 'San Isidro 12', 2),   -- Reponedor
(17, 1, 2500.00, 'Paseo Colón 100', 3), -- Almacenero
(18, 1, 2500.00, 'La Castellana 400', 3), -- Almacenero
(19, 1, 2200.00, 'Almirante Grau 10', 3), -- Almacenero
(20, 1, 2300.00, 'Las Palmas 33', 4),   -- Inspector
(21, 1, 2500.00, 'Calle Real 21', 4),   -- Inspector
(22, 1, 2400.00, 'Calle Los Olivos 56', 4); -- Inspector

select * from Empleado;

-- Cliente
insert into Cliente (codigo_cliente, codigo_usuario, estado_cliente)
values
(1, 1, 'Activo'),
(2, 2, 'Activo'),
(3, 3, 'Activo'),
(4, 4, 'Activo'),
(5, 5, 'Activo'),
(6, 6, 'Activo'),
(7, 7, 'Activo'),
(8, 8, 'Activo'),
(9, 9, 'Activo'),
(10, 10, 'Activo');

select * from Cliente;

-- Descuento Cliente
insert into descuento_cliente (codigo_descuento, descuento, descripcion)
values
(1, 10.00, 'Descuento por estudiante'),
(2, 5.00, 'Descuento por fidelidad'),
(3, 15.00, 'Descuento por promociones especiales'),
(4, 20.00, 'Descuento por primera compra');

select * from descuento_cliente;


-- Tipo Cliente
insert into tipo_cliente (codigo_cliente, tipo_cliente, codigo_descuento, descripcion)
values
(1, 'Estudiante', 1, 'Cliente con descuento por ser estudiante'),
(2, 'Fidelidad', 2, 'Cliente con descuento por compras recurrentes'),
(3, 'Promoción Especial', 3, 'Cliente con descuento por promociones especiales'),
(4, 'Primera Compra', 4, 'Cliente con descuento por realizar su primera compra');

select * from tipo_cliente;

-- Proveedores
insert into Proveedor (codigo_proveedor, nombre_companya, nombre_contacto, numero_contacto, calle_proveedor, ciudad_proveedor, estado_proveedor, url_proveedor)
values
(1, 'Dole Food Company', 'Dole Food', 312345678, '123 Main St', 'Los Angeles', 'California', 'www.dole.com'),
(2, 'Fresh Del Monte Produce', 'Fresh Produce', 423456789, '456 Elm St', 'Miami', 'Florida', 'www.freshdelmonte.com'),
(3, 'Chiquita Brands International', 'Brands Inter.', 534567890, '789 Oak St', 'Chicago', 'Illinois', 'www.chiquita.com'),
(4, 'Nestle', 'Nestle congelados', 645678901, '321 Pine St', 'New York', 'New York', 'www.nestle.com'),
(5, 'McCain Foods', 'McCain', 756789012, '654 Cedar St', 'San Francisco', 'California', 'www.mccain.com'),
(6, 'General Mills', 'G. Mills Congelados', 867890123, '987 Maple St', 'Minneapolis', 'Minnesota', 'www.generalmills.com'),
(7, 'Tyson Foods', 'Tyson foods', 978901234, '753 Oak St', 'Dallas', 'Texas', 'www.tysonfoods.com'),
(8, 'JBS', 'JBS', 109012345, '852 Pine St', 'Kansas City', 'Missouri', 'www.jbsusa.com'),
(9, 'Cargill', 'Cargill', 210123456, '159 Elm St', 'Wichita', 'Kansas', 'www.cargill.com'),
(10, 'Danone', 'Danone', 321234567, '753 Cedar St', 'Boca Raton', 'Florida', 'www.danone.com'),
(11, 'Nestle', 'Nestle Lacteos', 432345678, '951 Oak St', 'Los Angeles', 'California', 'www.nestle.com'),
(12, 'Grupo Lala', 'Lala', 543456789, '357 Maple St', 'Mexico City', 'CDMX', 'www.lala.com.mx'),
(13, 'Oscar Mayer', 'Oscar Mayer', 654567890, '741 Elm St', 'Chicago', 'Illinois', 'www.oscarmayer.com'),
(14, 'Hormel Foods', 'Hormel', 765678901, '852 Oak St', 'Austin', 'Minnesota', 'www.hormelfoods.com'),
(15, 'Boar s Head', 'Boar', 876789012, '963 Pine St', 'Sarasota', 'Florida', 'www.boarshead.com'),
(16, 'General Mills', 'G. Mills abarrotes', 987890120, '357 Elm St', 'Minneapolis', 'Minnesota', 'www.generalmills.com'),
(17, 'Kraft Heinz', 'Kraft Heinz abarrotes', 198901230, '654 Cedar St', 'Chicago', 'Illinois', 'www.kraftheinz.com'),
(18, 'Kellogg s', 'Kellogg s abarrotes', 209012346, '753 Pine St', 'Battle Creek', 'Michigan', 'www.kelloggcompany.com'),
(19, 'Kellogg s', 'Kellogg s desayunos', 310123450, '951 Elm St', 'Battle Creek', 'Michigan', 'www.kelloggcompany.com'),
(20, 'General Mills', 'G. Mills desayunos', 421234565, '357 Oak St', 'Minneapolis', 'Minnesota', 'www.generalmills.com'),
(21, 'Quaker Oats Company', 'Quaker Comp.', 532345672, '741 Maple St', 'Chicago', 'Illinois', 'www.quakeroats.com'),
(22, 'Grupo Bimbo', 'Bimbo', 643456787, '852 Elm St', 'Mexico City', 'CDMX', 'www.grupobimbo.com'),
(23, 'Flowers Foods', 'Flowers Foods', 754567892, '963 Oak St', 'Atlanta', 'Georgia', 'www.flowersfoods.com'),
(24, 'McKee Foods Corporation', 'Mckee Corp.', 865678901, '741 Pine St', 'Chattanooga', 'Tennessee', 'www.mckeefoods.com'),
(25, 'Nestlé', 'Nestle comidas preparadas', 976789010, '357 Maple St', 'Vevey', 'Vaud', 'www.nestle.com'),
(26, 'Kraft Heinz', 'Kraft comidas preparadas', 987890124, '951 Elm St', 'Chicago', 'Illinois', 'www.kraftheinz.com'),
(27, 'Conagra Brands', 'Conagra brands', 198901234, '357 Cedar St', 'Chicago', 'Illinois', 'www.conagrabrands.com'),
(28, 'The Coca-Cola Company', 'Coca cola', 209012340, '741 Oak St', 'Atlanta', 'Georgia', 'www.coca-colacompany.com'),
(29, 'PepsiCo', 'Pepsi', 310123459, '852 Pine St', 'Purchase', 'New York', 'www.pepsico.com'),
(30, 'Anheuser-Busch InBev', 'Anheuser', 421234560, '963 Elm St', 'St. Louis', 'Missouri', 'www.ab-inbev.com'),
(31, 'Procter & Gamble', 'Procter Gamble bebe', 532345671, '741 Oak St', 'Cincinnati', 'Ohio', 'www.pg.com'),
(32, 'Johnson & Johnson', 'Johnson', 643456781, '852 Pine St', 'New Brunswick', 'New Jersey', 'www.jnj.com'),
(33, 'Kimberly-Clark', 'K Clark', 754567891, '963 Elm St', 'Dallas', 'Texas', 'www.kimberly-clark.com'),
(34, 'Procter & Gamble', 'Procter Gamble personal', 865678902, '741 Cedar St', 'Cincinnati', 'Ohio', 'www.pg.com'),
(35, 'Unilever', 'Unilever', 976789012, '852 Oak St', 'London', 'England', 'www.unilever.com'),
(36, 'Colgate-Palmolive', 'Colgate', 987890123, '963 Pine St', 'New York', 'New York', 'www.colgatepalmolive.com'),
(37, 'Procter & Gamble', 'Procter Gamble limpieza', 198901235, '741 Elm St', 'Cincinnati', 'Ohio', 'www.pg.com'),
(38, 'Clorox Company', 'Clorox', 209012349, '852 Cedar St', 'Oakland', 'California', 'www.thecloroxcompany.com'),
(39, 'Reckitt Benckiser', 'Reckitt', 310123454, '963 Oak St', 'Slough', 'Berkshire', 'www.reckitt.com'),
(40, 'Mars Petcare', 'Mars Petcare', 421234569, '741 Pine St', 'Franklin', 'Tennessee', 'www.mars.com'),
(41, 'Nestlé Purina PetCare', 'Nestle Purina', 532345670, '852 Elm St', 'St. Louis', 'Missouri', 'www.purina.com'),
(42, 'Hill s Pet Nutrition', 'Hill Pet', 643456780, '963 Oak St', 'Topeka', 'Kansas', 'www.hillspet.com');

select * from Proveedor;

-- Categorias
INSERT INTO categoria_producto (codigo_categoria, nombre_categoria, descripcion, calidad)
VALUES
(1, 'Frutas y verduras', 'pasillo 1', 'Alta'),
(2, 'Congelados', 'pasillo 2', 'Alta'),
(3, 'Carnes, aves y pescados', 'pasillo 3', 'Alta'),
(4, 'Lácteos y huevos', 'pasillo 4', 'Alta'),
(5, 'Fiambres', 'pasillo 5', 'Alta'),
(6, 'Abarrotes', 'pasillo 6', 'Alta'),
(7, 'Desayunos', 'pasillo 7', 'Alta'),
(8, 'Panadería y pastelería', 'pasillo 8', 'Alta'),
(9, 'Comidas preparadas', 'pasillo 9', 'Alta'),
(10, 'Bebidas', 'pasillo 10', 'Alta'),
(11, 'Cuidado de bebé', 'pasillo 11', 'Alta'),
(12, 'Cuidado personal', 'pasillo 12', 'Alta'),
(13, 'Limpieza', 'pasillo 13', 'Alta'),
(14, 'Mascotas', 'pasillo 14', 'Alta');

select * from categoria_producto;

-- Productos
INSERT INTO Producto (codigo_producto, codigo_proveedor, codigo_categoria, nombre_producto, precio_unitario, stock_inicial, stock_actual)
VALUES

-- Productos para la categoria "Fruta y Verduras"
(1, 1, 1, 'Naranja para jugo x kg', 2.00, 200, 199),
(2, 1, 1, 'Maracuya x kg', 5.00, 180, 178),
(3, 1, 1, 'Manzana Israel x kg', 3.50, 250, 247),
(4, 1, 1, 'Pera x kg', 2.50, 220, 220),
(5, 1, 1, 'Uva roja x kg', 1.90, 150, 150),
(6, 1, 1, 'Sandia corte', 14.00, 50, 50),
(7, 1, 1, 'Melon x kg', 3.30, 179, 179),
(8, 2, 1, 'Papaya x kg', 4.00, 230, 230),
(9, 2, 1, 'Piña Hawai x kg', 2.79, 120, 120),
(10, 2, 1, 'Platano de seda x kg', 2.00, 290, 290),
(11, 2, 1, 'Papa blanca x kg', 2.60, 210, 210),
(12, 2, 1, 'Cebolla blanca x kg', 4.20, 199, 199),
(13, 2, 1, 'Cebolla roja x kg', 4.10, 199, 199),
(14, 2, 1, 'Zapallo x kg', 4.09, 167, 167),
(15, 3, 1, 'Tomate x kg', 3.78, 201, 201),
(16, 3, 1, 'Champiñones 200g', 6.20, 100, 100),
(17, 3, 1, 'Zanahoria x kg', 2.59, 145, 145),
(18, 3, 1, 'Camote amarillo x kg', 2.32, 105, 105),
(19, 3, 1, 'Pimiento rojo x kg', 7.00, 90, 90),
(20, 3, 1, 'Pepinillo x kg', 2.10, 140, 140),


-- Productos para la categoría "Congelados"
(21, 4, 2, 'Pizza Americana 420g 1un', 25.00, 70, 70),
(22, 4, 2, 'Helado de chocolate pote 900 ml', 19.90, 60, 60),
(23, 4, 2, 'Nuggets de pollo 15un', 11.00, 75, 75),
(24, 4, 2, 'Helado tricolor pote 900 ml', 19.90, 80, 80),
(25, 4, 2, 'Hamburguesa de carne 850 g', 13.00, 100, 100),
(26, 4, 2, 'Hamburguesa de pollo 850 g', 12.00, 90, 90),
(27, 4, 2, 'Siu Mai de cerdo caja 12un', 13.99, 50, 50),
(28, 5, 2, 'Helado mini sandwich 10un', 20.00, 40, 40),
(29, 5, 2, 'Milanesa 415 g', 18.00, 100, 100),
(30, 5, 2, 'Alitas a la brasa 400 g', 16.00, 99, 99),
(31, 5, 2, 'Chicharron de pollo 450 g', 24.00, 88, 88),
(32, 5, 2, 'Helado bombones pote 216 ml', 14.00, 65, 65),
(33, 5, 2, 'Pop Corn Chicken bolsa 450 g', 16.00, 55, 55),
(34, 5, 2, 'Tequeños con queso caja 12 un', 19.00, 45, 45),
(35, 6, 2, 'Helado frio rico 4 un', 19.30, 50, 50),
(36, 6, 2, 'Ravioles de carne bolsa 500 g', 18.65, 69, 69),
(37, 6, 2, 'Waffle tradicional bolsa 210 g', 11.00, 35, 35),
(38, 6, 2, 'Wantan de cerdo caja 12un', 11.90, 36, 36),
(39, 6, 2, 'Pan artesanal congelado bolsa 6 un', 23.90, 30, 30),
(40, 6, 2, 'Empanada de carne caja 16 un', 19.00, 72, 72),


-- Productos para la categoría "Carnes, aves y pescados"
(41, 7, 3, 'Pollo entero 1 kg', 10.00, 100, 100),
(42, 7, 3, 'Bistec de res x kg', 15.50, 80, 80),
(43, 7, 3, 'Filete de salmón x kg', 20.00, 60, 60),
(44, 7, 3, 'Chuletas de cerdo x kg', 12.50, 90, 90),
(45, 7, 3, 'Camarones pelados x kg', 18.00, 70, 70),
(46, 7, 3, 'Pechuga de pollo x kg', 9.50, 120, 120),
(47, 7, 3, 'Lomo de res x kg', 18.00, 85, 85),
(48, 8, 3, 'Atún en lata', 3.50, 150, 150),
(49, 8, 3, 'Hamburguesas de ternera (4 uni)', 8.00, 100, 100),
(50, 8, 3, 'Salmón ahumado 200g', 14.50, 75, 75),
(51, 8, 3, 'Carne molida de cerdo x kg', 11.00, 95, 95),
(52, 8, 3, 'Filete de tilapia x kg', 16.00, 65, 65),
(53, 8, 3, 'Muslos de pollo x kg', 7.50, 110, 110),
(54, 8, 3, 'Cortes de res surtidos x kg', 19.50, 80, 80),
(55, 9, 3, 'Pulpo fresco x kg', 22.00, 50, 50),
(56, 9, 3, 'Alitas de pollo x kg', 6.50, 130, 130),
(57, 9, 3, 'Salchichas de pollo (10 uni)', 5.00, 140, 140),
(58, 9, 3, 'Filete de trucha x kg', 13.00, 75, 75),
(59, 9, 3, 'Corte de carne para asar x kg', 17.00, 90, 90),
(60, 9, 3, 'Filete de pez espada x kg', 24.00, 60, 60),


-- Productos para la categoría "Lácteos y huevos"
(61, 10, 4, 'Leche entera 1L', 3.50, 200, 200),
(62, 10, 4, 'Huevos blancos (12 uni)', 2.50, 150, 150),
(63, 10, 4, 'Yogur natural 500g', 1.80, 180, 180),
(64, 10, 4, 'Queso cheddar 200g', 5.00, 100, 100),
(65, 10, 4, 'Mantequilla 250g', 4.20, 120, 120),
(66, 10, 4, 'Leche descremada 1L', 3.20, 190, 190),
(67, 10, 4, 'Yogur de frutas 200g', 1.50, 160, 160),
(68, 11, 4, 'Queso mozzarella 250g', 4.80, 110, 110),
(69, 11, 4, 'Crema de leche 200ml', 2.70, 140, 140),
(70, 11, 4, 'Leche de almendras 1L', 5.00, 100, 100),
(71, 11, 4, 'Yogur griego 500g', 2.00, 170, 170),
(72, 11, 4, 'Queso crema 200g', 3.50, 130, 130),
(73, 11, 4, 'Leche de coco 1L', 4.50, 120, 120),
(74, 11, 4, 'Yogur de vainilla 200g', 1.70, 180, 180),
(75, 12, 4, 'Queso parmesano 100g', 6.50, 90, 90),
(76, 12, 4, 'Leche de soja 1L', 4.00, 130, 130),
(77, 12, 4, 'Yogur de fresa 200g', 1.60, 190, 190),
(78, 12, 4, 'Queso azul 150g', 7.00, 80, 80),
(79, 12, 4, 'Leche sin lactosa 1L', 4.20, 140, 140),
(80, 12, 4, 'Yogur de arándanos 200g', 1.80, 200, 200),


-- Productos para la categoría "Fiambres"
(81, 13, 5, 'Jamón cocido 100g', 2.50, 200, 200),
(82, 13, 5, 'Salame picado grueso 150g', 3.20, 180, 180),
(83, 13, 5, 'Queso de cerdo 200g', 4.50, 150, 150),
(84, 13, 5, 'Mortadela 100g', 2.00, 220, 220),
(85, 13, 5, 'Chorizo parrillero 150g', 3.80, 190, 190),
(86, 13, 5, 'Salchicha Frankfurt 200g', 4.00, 160, 160),
(87, 13, 5, 'Pechuga de pavo 100g', 3.50, 230, 230),
(88, 14, 5, 'Salame italiano 150g', 4.20, 200, 200),
(89, 14, 5, 'Queso provolone 200g', 5.00, 170, 170),
(90, 14, 5, 'Salchichón 100g', 2.80, 240, 240),
(91, 14, 5, 'Salame de campo 150g', 3.90, 210, 210),
(92, 14, 5, 'Queso de cabra 200g', 5.50, 180, 180),
(93, 14, 5, 'Jamón serrano 100g', 4.50, 250, 250),
(94, 14, 5, 'Salame español 150g', 4.80, 220, 220),
(95, 15, 5, 'Queso ahumado 200g', 6.00, 190, 190),
(96, 15, 5, 'Bondiola 100g', 3.20, 260, 260),
(97, 15, 5, 'Salame de pollo 150g', 3.50, 230, 230),
(98, 15, 5, 'Queso azul 200g', 5.80, 200, 200),
(99, 15, 5, 'Panceta 100g', 3.80, 270, 270),
(100, 15, 5, 'Longaniza 150g', 3.60, 240, 240),


-- Productos para la categoría "Abarrotes"
(101, 16, 6, 'Arroz blanco 1kg', 3.50, 150, 150),
(102, 16, 6, 'Fideos tallarín 500g', 2.00, 200, 200),
(103, 16, 6, 'Azúcar blanca 1kg', 2.80, 180, 180),
(104, 16, 6, 'Harina de trigo 1kg', 2.50, 190, 190),
(105, 16, 6, 'Sal refinada 1kg', 1.50, 220, 220),
(106, 16, 6, 'Aceite vegetal 1L', 4.00, 170, 170),
(107, 16, 6, 'Café molido 250g', 5.50, 160, 160),
(108, 17, 6, 'Levadura en polvo 100g', 3.20, 190, 190),
(109, 17, 6, 'Sal de ajo 200g', 2.80, 200, 200),
(110, 17, 6, 'Galletas de avena 300g', 2.50, 220, 220),
(111, 17, 6, 'Salsa de tomate 500g', 2.90, 210, 210),
(112, 17, 6, 'Vinagre de manzana 500ml', 3.50, 180, 180),
(113, 17, 6, 'Lentejas 500g', 2.80, 230, 230),
(114, 17, 6, 'Harina de maíz 1kg', 2.30, 210, 210),
(115, 18, 6, 'Puré de tomate 400g', 1.90, 240, 240),
(116, 18, 6, 'Frijoles negros 500g', 3.00, 250, 250),
(117, 18, 6, 'Sal de mar 1kg', 2.20, 220, 220),
(118, 18, 6, 'Aceitunas verdes 200g', 4.50, 200, 200),
(119, 18, 6, 'Maicena 500g', 2.40, 230, 230),
(120, 18, 6, 'Pimienta molida 100g', 3.20, 210, 210),


-- Productos para la categoría "Desayunos"
(121, 19, 7, 'Cereal de maíz 500g', 4.50, 150, 150),
(122, 19, 7, 'Avena en hojuelas 1kg', 3.80, 180, 180),
(123, 19, 7, 'Leche descremada 1L', 2.50, 200, 200),
(124, 19, 7, 'Mermelada de fresa 250g', 2.80, 220, 220),
(125, 19, 7, 'Café instantáneo 200g', 6.00, 150, 150),
(126, 19, 7, 'Yogur natural 200g', 1.50, 200, 200),
(127, 19, 7, 'Miel de abeja 500g', 5.50, 180, 180),
(128, 20, 7, 'Té negro 100g', 3.20, 190, 190),
(129, 20, 7, 'Mantequilla 250g', 3.80, 200, 200),
(130, 20, 7, 'Pan de molde 500g', 2.50, 220, 220),
(131, 20, 7, 'Café con leche 250g', 4.90, 210, 210),
(132, 20, 7, 'Cacao en polvo 200g', 2.80, 180, 180),
(133, 20, 7, 'Galletas de chocolate 300g', 2.50, 220, 220),
(134, 20, 7, 'Jugo de naranja 1L', 3.50, 210, 210),
(135, 21, 7, 'Café descafeinado 200g', 6.20, 160, 160),
(136, 21, 7, 'Mantequilla de maní 250g', 4.50, 190, 190),
(137, 21, 7, 'Tostadas de trigo 400g', 2.30, 210, 210),
(138, 21, 7, 'Jalea de frutas 200g', 2.90, 190, 190),
(139, 21, 7, 'Cereal de avena 500g', 3.80, 230, 230),
(140, 21, 7, 'Mantequilla de almendras 250g', 5.00, 180, 180),


-- Productos para la categoría "Panadería y pastelería"
(141, 22, 8, 'Pan francés 500g', 2.50, 200, 198),
(142, 22, 8, 'Croissant 1un', 1.80, 180, 176),
(143, 22, 8, 'Torta de chocolate 1kg', 15.00, 50, 45),
(144, 22, 8, 'Pan de queso 1un', 1.50, 220, 212),
(145, 22, 8, 'Donas surtidas 6un', 4.50, 150, 148),
(146, 22, 8, 'Tarta de frutas 1kg', 12.00, 60, 60),
(147, 22, 8, 'Pan de molde integral 500g', 2.80, 180, 180),
(148, 23, 8, 'Palmeritas 200g', 2.20, 190, 190),
(149, 23, 8, 'Torta de vainilla 1kg', 14.00, 70, 70),
(150, 23, 8, 'Baguette 1un', 1.80, 200, 200),
(151, 23, 8, 'Magdalenas 6un', 3.50, 160, 160),
(152, 23, 8, 'Cheesecake de fresa 500g', 9.50, 80, 80),
(153, 23, 8, 'Pan de centeno 500g', 2.70, 190, 190),
(154, 23, 8, 'Rosquillas de anís 200g', 2.00, 210, 210),
(155, 24, 8, 'Tarta de limón 1kg', 13.50, 90, 90),
(156, 24, 8, 'Pan integral 500g', 2.60, 200, 200),
(157, 24, 8, 'Bollería mixta 6un', 4.00, 170, 170),
(158, 24, 8, 'Torta de zanahoria 1kg', 11.50, 100, 100),
(159, 24, 8, 'Pan de avena 500g', 2.90, 180, 180),
(160, 24, 8, 'Buñuelos 6un', 3.20, 160, 160),


-- Productos para la categoría "Comidas preparadas"
(161, 25, 9, 'Lasagna de carne 500g', 9.99, 100, 100),
(162, 25, 9, 'Pollo a la parrilla 1un', 7.50, 150, 150),
(163, 25, 9, 'Empanadas argentinas 12un', 12.00, 120, 120),
(164, 25, 9, 'Hamburguesa con queso 1un', 5.50, 200, 200),
(165, 25, 9, 'Sushi surtido 20un', 14.99, 80, 80),
(166, 25, 9, 'Pizza margarita 12" 1un', 8.50, 180, 180),
(167, 25, 9, 'Burritos de pollo 2un', 6.99, 130, 130),
(168, 26, 9, 'Ensalada César 500g', 4.50, 160, 160),
(169, 26, 9, 'Tacos mexicanos 10un', 9.50, 100, 100),
(170, 26, 9, 'Pasta Alfredo 500g', 7.99, 140, 140),
(171, 26, 9, 'Risotto de champiñones 500g', 8.50, 120, 120),
(172, 26, 9, 'Croquetas de jamón 10un', 5.99, 180, 180),
(173, 26, 9, 'Pollo al curry 500g', 9.50, 110, 110),
(174, 26, 9, 'Wrap de vegetales 1un', 6.50, 140, 140),
(175, 27, 9, 'Lasaña de verduras 500g', 8.99, 100, 100),
(176, 27, 9, 'Sopa de pollo 500ml', 3.50, 200, 200),
(177, 27, 9, 'Arroz frito con pollo 500g', 7.99, 150, 150),
(178, 27, 9, 'Empanadas de pollo 12un', 11.50, 120, 120),
(179, 27, 9, 'Pollo agridulce 500g', 8.99, 90, 90),
(180, 27, 9, 'Hamburguesa vegetariana 1un', 6.50, 160, 160),


-- Productos para la categoría "Bebidas"
(181, 28, 10, 'Agua mineral 500ml', 1.50, 200, 200),
(182, 28, 10, 'Refresco cola 2L', 2.99, 150, 150),
(183, 28, 10, 'Jugo de naranja 1L', 3.50, 180, 180),
(184, 28, 10, 'Cerveza lager 330ml', 2.50, 250, 250),
(185, 28, 10, 'Vino tinto 750ml', 12.99, 100, 100),
(186, 28, 10, 'Agua de coco 500ml', 2.99, 120, 120),
(187, 28, 10, 'Refresco limón 2L', 2.99, 180, 180),
(188, 29, 10, 'Jugo de manzana 1L', 3.50, 160, 160),
(189, 29, 10, 'Cerveza artesanal 500ml', 4.50, 90, 90),
(190, 29, 10, 'Vino blanco 750ml', 11.99, 130, 130),
(191, 29, 10, 'Jugo de piña 1L', 3.50, 170, 170),
(192, 29, 10, 'Soda 330ml', 1.99, 200, 200),
(193, 29, 10, 'Refresco naranja 2L', 2.99, 150, 150),
(194, 29, 10, 'Jugo de uva 1L', 3.50, 180, 180),
(195, 30, 10, 'Cerveza sin alcohol 330ml', 2.99, 120, 120),
(196, 30, 10, 'Vino rosado 750ml', 10.99, 110, 110),
(197, 30, 10, 'Jugo de mango 1L', 3.50, 150, 150),
(198, 30, 10, 'Energizante 250ml', 2.50, 180, 180),
(199, 30, 10, 'Refresco cola light 2L', 2.99, 160, 160),
(200, 30, 10, 'Jugo de frutas mixtas 1L', 3.50, 190, 190),


-- Productos para la categoría "Cuidado de bebé"
(201, 31, 11, 'Pañales desechables talla P (20 un)', 10.99, 100, 100),
(202, 31, 11, 'Toallitas húmedas para bebé (80 un)', 5.99, 150, 150),
(203, 31, 11, 'Shampoo para bebé (250 ml)', 8.50, 120, 120),
(204, 31, 11, 'Crema para rozaduras (100 g)', 7.99, 80, 80),
(205, 31, 11, 'Aceite para bebé (200 ml)', 6.99, 100, 100),
(206, 31, 11, 'Toallitas de algodón (50 un)', 3.99, 180, 180),
(207, 31, 11, 'Loción hidratante para bebé (200 ml)', 9.99, 90, 90),
(208, 32, 11, 'Talco para bebé (150 g)', 4.50, 120, 120),
(209, 32, 11, 'Gel de baño para bebé (200 ml)', 7.99, 100, 100),
(210, 32, 11, 'Toallitas desinfectantes para manos (40 un)', 4.99, 80, 80),
(211, 32, 11, 'Cepillo y peine para bebé', 5.50, 150, 150),
(212, 32, 11, 'Loción repelente de insectos para bebé (120 ml)', 10.99, 120, 120),
(213, 32, 11, 'Cortauñas para bebé', 3.50, 200, 200),
(214, 32, 11, 'Bálsamo labial para bebé', 4.99, 150, 150),
(215, 33, 11, 'Cepillo de dientes para bebé', 5.50, 180, 180),
(216, 33, 11, 'Termómetro digital para bebé', 9.99, 100, 100),
(217, 33, 11, 'Chupete para bebé', 3.50, 200, 200),
(218, 33, 11, 'Protector de enchufes para bebé (12 un)', 6.99, 120, 120),
(219, 33, 11, 'Jabón líquido para manos de bebé (250 ml)', 8.99, 100, 100),
(220, 33, 11, 'Esponja de baño para bebé', 4.50, 180, 180),


-- Productos para la categoría "Cuidado personal"
(221, 34, 12, 'Cepillo de dientes eléctrico', 29.99, 100, 100),
(222, 34, 12, 'Crema facial hidratante (50 ml)', 15.99, 120, 120),
(223, 34, 12, 'Desodorante en aerosol (150 ml)', 7.50, 150, 150),
(224, 34, 12, 'Champú anticaspa (250 ml)', 9.99, 100, 100),
(225, 34, 12, 'Gel de ducha refrescante (500 ml)', 12.99, 80, 80),
(226, 34, 12, 'Acondicionador para cabello (200 ml)', 8.99, 120, 120),
(227, 34, 12, 'Cuchillas de afeitar desechables (6 un)', 6.99, 90, 90),
(228, 35, 12, 'Loción corporal hidratante (200 ml)', 10.50, 100, 100),
(229, 35, 12, 'Gel fijador para cabello (150 ml)', 6.99, 120, 120),
(230, 35, 12, 'Cepillo para cabello', 5.99, 80, 80),
(231, 35, 12, 'Protector solar FPS 50+ (100 ml)', 14.99, 150, 150),
(232, 35, 12, 'Espuma de afeitar (200 ml)', 7.99, 100, 100),
(233, 35, 12, 'Crema de manos hidratante (100 ml)', 6.99, 120, 120),
(234, 35, 12, 'Desodorante roll-on (50 ml)', 4.99, 150, 150),
(235, 36, 12, 'Lima de uñas', 2.50, 200, 200),
(236, 36, 12, 'Gel de peinado para cabello (200 ml)', 7.99, 100, 100),
(237, 36, 12, 'Mascarilla facial rejuvenecedora (50 ml)', 12.99, 120, 120),
(238, 36, 12, 'Gel antibacterial (100 ml)', 4.50, 150, 150),
(239, 36, 12, 'Crema depilatoria (200 ml)', 9.99, 80, 80),
(240, 36, 12, 'Toallas desmaquillantes (50 un)', 7.99, 100, 100),


-- Productos para la categoría "Limpieza"
(241, 37, 13, 'Detergente líquido para ropa (1 litro)', 12.99, 150, 150),
(242, 37, 13, 'Limpiavidrios (500 ml)', 6.99, 120, 120),
(243, 37, 13, 'Jabón en barra antibacterial (4 un)', 5.50, 180, 180),
(244, 37, 13, 'Esponjas para lavar platos (6 un)', 4.99, 200, 200),
(245, 37, 13, 'Desinfectante multiusos (1 litro)', 9.99, 150, 150),
(246, 37, 13, 'Toallas de papel (4 rollos)', 6.50, 180, 180),
(247, 37, 13, 'Lavaplatos en polvo (500 g)', 8.99, 120, 120),
(248, 38, 13, 'Desodorante de ambiente (250 ml)', 5.99, 150, 150),
(249, 38, 13, 'Paños de microfibra (5 un)', 7.99, 200, 200),
(250, 38, 13, 'Limpiador de baños (500 ml)', 7.50, 120, 120),
(251, 38, 13, 'Limpiador multiusos (1 litro)', 8.99, 150, 150),
(252, 38, 13, 'Bolsas de basura (30 litros, 50 un)', 9.99, 180, 180),
(253, 38, 13, 'Removedor de manchas (250 ml)', 6.99, 120, 120),
(254, 38, 13, 'Cepillo para inodoro', 4.50, 150, 150),
(255, 39, 13, 'Limpiador en gel (500 ml)', 7.99, 200, 200),
(256, 39, 13, 'Detergente en polvo para ropa (1 kg)', 11.99, 150, 150),
(257, 39, 13, 'Desodorante para alfombras (500 ml)', 6.99, 120, 120),
(258, 39, 13, 'Guantes de limpieza (par)', 3.99, 180, 180),
(259, 39, 13, 'Limpiador de pisos (1 litro)', 8.99, 150, 150),
(260, 39, 13, 'Aromatizante en aerosol (250 ml)', 5.99, 150, 150),


-- Productos para la categoría "Mascotas"
(261, 40, 14, 'Comida para perros (5 kg)', 35.99, 50, 50),
(262, 40, 14, 'Arena para gatos (10 kg)', 15.99, 80, 80),
(263, 40, 14, 'Collar para perros', 8.50, 100, 100),
(264, 40, 14, 'Juguete para gatos', 4.99, 120, 120),
(265, 40, 14, 'Alimento húmedo para perros (400 g)', 2.99, 150, 150),
(266, 40, 14, 'Cama para perros pequeños', 25.99, 60, 60),
(267, 40, 14, 'Arena absorbente para roedores (1 kg)', 6.99, 100, 100),
(268, 41, 14, 'Snacks para perros (200 g)', 3.99, 120, 120),
(269, 41, 14, 'Juguete interactivo para perros', 7.50, 150, 150),
(270, 41, 14, 'Comida para pájaros (1 kg)', 9.99, 80, 80),
(271, 41, 14, 'Arena para roedores (2 kg)', 8.99, 100, 100),
(272, 41, 14, 'Rascador para gatos', 19.99, 120, 120),
(273, 41, 14, 'Comida para peces tropicales (100 g)', 4.50, 150, 150),
(274, 41, 14, 'Cepillo para perros y gatos', 6.50, 80, 80),
(275, 42, 14, 'Transportadora para mascotas', 29.99, 100, 100),
(276, 42, 14, 'Comida para hurones (1 kg)', 12.99, 120, 120),
(277, 42, 14, 'Collar antipulgas para perros', 11.99, 150, 150),
(278, 42, 14, 'Juguete para pájaros', 3.99, 80, 80),
(279, 42, 14, 'Arena para reptiles (5 kg)', 18.99, 100, 100),
(280, 42, 14, 'Alimento para peces dorados (250 g)', 5.99, 120, 120);

select * from Producto;
describe proveedor;

create table user_iniciado(
codigo_userlog int,
dni_userlog varchar(8), 
fecha_registrouserlog date,
correo_userlog varchar(100),
genero_userlog varchar(15),
nombre_userlog varchar(100), 
apellido_userlog varchar(100),
calle_userlog varchar(100),
ciudad_userlog varchar(100),
estado_userlog varchar(50),
telefono_userlog char(15),
estado_clientelog varchar(100),
Foreign Key (codigo_userlog) references Usuario(codigo_usuario)
);

select * from usuario
DELIMITER //
create procedure cliente_login(
codigo_cliente_log int
)
Begin
declare dni_logged varchar(8);
declare fecharegistro_logged date;
declare correo_logged varchar(100);
declare genero_logged varchar(15);
declare nombre_logged varchar(100);
declare apellido_logged varchar(100);
declare calle_logged varchar(100);
declare ciudad_logged varchar(100);
declare estado_logged varchar(50);
declare telefono_logged varchar(50);

select dni_usuario from Usuario where codigo_usuario = codigo_cliente_log into dni_logged;
select fecha_registro_usuario from Usuario where codigo_usuario = codigo_cliente_log into fecharegistro_logged;
select correo_usuario from Usuario where codigo_usuario = codigo_cliente_log into correo_logged;
select genero_usuario from Usuario where codigo_usuario = codigo_cliente_log into genero_logged;
select nombre_usuario from Usuario where codigo_usuario = codigo_cliente_log into nombre_logged;
select apellido_usuario from Usuario where codigo_usuario = codigo_cliente_log into apellido_logged;
select calle_usuario from Usuario where codigo_usuario = codigo_cliente_log into calle_logged;
select ciudad_usuario from Usuario where codigo_usuario = codigo_cliente_log into ciudad_logged;
select estado_usuario from Usuario where codigo_usuario = codigo_cliente_log into estado_logged;
select telefono_usuario from Usuario where codigo_usuario = codigo_cliente_log into telefono_logged;

delete from user_iniciado;
insert into user_iniciado values (codigo_cliente_log, dni_logged, fecharegistro_logged, correo_logged, genero_logged, nombre_logged, apellido_logged, calle_logged, ciudad_logged, estado_logged, telefono_logged, null);
SELECT * FROM user_iniciado WHERE codigo_userlog = codigo_cliente_log;
End //
DELIMITER ;

CALL cliente_login('1');

select * from user_iniciado;
