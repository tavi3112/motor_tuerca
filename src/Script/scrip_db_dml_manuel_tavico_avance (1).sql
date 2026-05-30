use tmtm_in4cm;

insert into clientes (cedula, nombre_, direccion) values  
(1000000001, "Juan Perez", "Zona 1"),
(1000000002, "Maria Lopez", "Zona 2"),
(1000000003, "Carlos Ruiz", "Zona 3"),
(1000000004, "Ana Gomez", "Zona 4"),
(1000000005, "Luis Diaz", "Zona 5"),
(1000000006, "Sofia Mazariegos", "Zona 6"),
(1000000007, "Pedro Morales", "Zona 7"),
(1000000008, "Lucia Castro", "Zona 8"),
(1000000009, "Mario Paz", "Zona 9"),
(1000000010, "Elena Ríos", "Zona 10"),
(1000000011, "Andrés Guerra", "Zona 11"),
(1000000012, "Lucía Fuentes", "Zona 12"),
(1000000013, "Roberto Morales", "Zona 13"),
(1000000014, "Carmen Ortíz", "Zona 14"),
(1000000015, "Diego Juárez", "Zona 15"),
(1000000016, "Estela Sosa", "Zona 16"),
(1000000017, "Fernando Lima", "Zona 17"),
(1000000018, "Gabriela Cruz", "Zona 18"),
(1000000019, "Héctor Maldonado", "Zona 19"),
(1000000020, "Ingrid Vásquez", "Zona 20");

insert into vehiculos (placa, marca_, modelo_, color_, cliente_cedula) values
(2001, "Toyota", "Corolla", "Blanco", 1000000001),
(2002, "Honda", "Civic", "Negro", 1000000002),
(2003, "Ford", "Fiesta", "Rojo", 1000000003),
(2004, "Nissan", "Sentra", "Gris", 1000000004),
(2005, "Mazda", "3", "Azul", 1000000005),
(2006, "Hyundai", "Elantra", "Blanco", 1000000006),
(2007, "Kia", "Rio", "Verde", 1000000007),
(2008, "Mitsubishi", "Lancer", "Negro", 1000000008),
(2009, "Suzuki", "Swift", "Gris", 1000000009),
(2010, "Toyota", "Hilux", "Negro", 1000000010),
(2011, "Honda", "CR-V", "Azul", 1000000011),
(2012, "Ford", "Ranger", "Blanco", 1000000012),
(2013, "Nissan", "Navara", "Gris", 1000000013),
(2014, "Mazda", "BT-50", "Negro", 1000000014),
(2015, "Hyundai", "Tucson", "Rojo", 1000000015),
(2016, "Kia", "Sorento", "Plata", 1000000016),
(2017, "Mitsubishi", "Montero", "Blanco", 1000000017),
(2018, "Toyota", "Prado", "Negro", 1000000018),
(2019, "Honda", "Pilot", "Azul", 1000000019),
(2020, "Ford", "Escape", "Gris", 1000000020);

insert into mecanicos (numero_empleado, nombre, nivel_tecnico) values
(501, "Roberto Gomez", "Senior"),
(502, "Elena Ramirez", "Junior"),
(503, "Jorge Castillo", "Master"),
(504, "Luis Herrera", "Senior"),
(505, "Ana Solis", "Junior"),
(506, "Pedro Alva", "Senior"),
(507, "Miguel Cifuentes", "Master"),
(508, "Laura Méndez", "Junior"),
(509, "Andrés Guerra", "Senior"),
(510, "Lucía Fuentes", "Junior"),
(511, "Roberto Morales", "Senior"),
(512, "Carmen Ortíz", "Master"),
(513, "Diego Juárez", "Junior"),
(514, "Estela Sosa", "Senior"),
(515, "Fernando Lima", "Senior"),
(516, "Gabriela Cruz", "Junior"),
(517, "Héctor Maldonado", "Master"),
(518, "Ingrid Vásquez", "Senior"),
(519, "Sofía Paz", "Junior"),
(520, "Carlos Gómez", "Senior");

insert into ordenes_servici (numero_orden, fecha_ingreso, diagnostico_inicial, presupuesto, vehiculo_placa) values  
(3001, "2026-06-01", "Cambio aceite", 400.00, 2001),
(3002, "2026-06-01", "Frenos gastados", 200.00, 2002),
(3003, "2026-06-02", "Cambio bateria", 700.00, 2003),
(3004, "2026-06-03", "Revision general", 500.00, 2004),
(3005, "2026-06-04", "Fugas motor", 1200.00, 2005),
(3006, "2026-06-05", "Sistema electrico", 300.00, 2006),
(3007, "2026-06-06", "Cambio bujias", 150.00, 2007),
(3008, "2026-06-07", "Filtro aire", 100.00, 2008),
(3009, "2026-06-07", "Fajas tiempo", 800.00, 2009),
(3010, "2026-06-08", "Alineacion", 250.00, 2010),
(3011, "2026-06-10", "Luces", 150.00, 2011),
(3012, "2026-06-11", "Suspensión", 900.00, 2012),
(3013, "2026-06-12", "Frenos ABS", 1100.00, 2013),
(3014, "2026-06-15", "Bomba gasolina", 450.00, 2014),
(3015, "2026-06-16", "Radiador", 600.00, 2015),
(3016, "2026-06-18", "Aire acondicionado", 750.00, 2016),
(3017, "2026-06-19", "Limpieza inyectores", 350.00, 2017),
(3018, "2026-06-20", "Cambio llantas", 1500.00, 2018),
(3019, "2026-06-22", "Motor arranque", 500.00, 2019),
(3020, "2026-06-25", "Escape", 400.00, 2020);

insert into detalle_repuesto (codigo_repuesto, numero_orden, cantidad) values
(901, 3001, 1), (902, 3002, 2), (905, 3003, 1), (903, 3004, 4), (901, 3005, 1),
(902, 3006, 2), (905, 3007, 1), (903, 3008, 4), (901, 3009, 1), (902, 3010, 2),
(905, 3011, 1), (903, 3012, 4), (901, 3013, 1), (902, 3014, 2), (905, 3015, 1),
(903, 3016, 4), (901, 3017, 1), (902, 3018, 2), (905, 3019, 1), (903, 3020, 4);

call sp_crear_cliente(2026039, "Manuel Ramos", "Zona 10");
call sp_crear_vehiculo(9999, "Toyota", "Supra", "Rojo", 2026039);
call sp_crear_mecanico(599, "Andre Zabala", "Master");
call sp_crear_orden(3099, "2026-05-18", "Revision completa", 1000.00, 9999);

select * from vw_clientes;
select * from vw_vehiculos;
select * from vw_mecanicos;
select * from vw_repuestos;
select * from vw_ordenes;

select * from vw_detalle_completo_orden;