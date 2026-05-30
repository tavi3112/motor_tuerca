-- manuel de jesus tavico ramos 
-- carnet 2026272

-- drop database if exists tmtm_in4cm;
create database if not exists tmtm_in4cm;
use tmtm_in4cm;

-- 1. Clientes (Tabla Maestra)
create table clientes (
    cedula bigint primary key,
    nombre_ varchar(100) not null,
    direccion text not null
);

-- 2. Vehículos (Referencia a Clientes)
create table vehiculos(
    placa bigint primary key,
    marca_ varchar(50) not null,
    modelo_ varchar(50) not null,
    color_ varchar(30) not null,
    cliente_cedula bigint, -- Cambiado a bigint para coincidir con clientes
    constraint fk_vehiculo_cliente foreign key (cliente_cedula) 
        references clientes(cedula) on delete cascade
);

-- 3. Ordenes de Servicio (Referencia a Vehículos)
create table ordenes_servici(
    numero_orden bigint primary key,
    fecha_ingreso date,
    diagnostico_inicial text,
    presupuesto decimal (10,2),
    vehiculo_placa bigint, -- Cambiado a bigint para coincidir con vehiculos
    constraint fk_orden_vehiculo foreign key (vehiculo_placa) 
        references vehiculos(placa) on delete cascade
);

-- 4. Mecánicos
create table mecanicos(
    numero_empleado bigint primary key,
    nombre varchar(100),
    nivel_tecnico varchar(50)
);

-- 5. Repuestos
create table repuestos(
    codigo bigint primary key,
    nombre_ varchar(50), -- Aumenté un poco el tamaño
    precio_unitario_ decimal(10,2)
);

-- 6. Detalle Mecánicos (Tabla intermedia/detalle)
create table detalle_mecanicos(
    numero_empleado bigint,
    numero_orden bigint, -- Agregado para saber en qué orden trabajó
    horas_dedicadas decimal(5,2),
    primary key (numero_empleado, numero_orden),
    constraint fk_detalle_mecanico foreign key (numero_empleado) 
        references mecanicos(numero_empleado),
    constraint fk_detalle_mecanico_orden foreign key (numero_orden) 
        references ordenes_servici(numero_orden)
);

-- 7. Detalle Repuesto (Tabla intermedia/detalle)
create table detalle_repuesto(
    codigo_repuesto bigint, -- Cambiado a bigint
    numero_orden bigint,    -- Agregado para saber a qué orden pertenece el repuesto
    cantidad int,
    primary key (codigo_repuesto, numero_orden),
    constraint fk_detalle_repuesto foreign key (codigo_repuesto) 
        references repuestos(codigo),
    constraint fk_detalle_repuesto_orden foreign key (numero_orden) 
        references ordenes_servici(numero_orden)
);