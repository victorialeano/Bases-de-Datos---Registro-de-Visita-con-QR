--===========================================================
--SCRIP 02 INTRODUCCION DE DATOS 
--===========================================================
--Introduccion de catalogos a turno
insert into turno(nombre_del_turno) values
    ('Mañana (06:00-14:00)'),
    ('Tarde (14:00-22:00)'),
    ('Noche (22:00-06:00)');
	
--Introduccion de catalogos a estado
insert into estado(nombre) values
    ('Pendiente'),
    ('Expirado'),
    ('Dentro'),
    ('Finalizado');

--Introduccion de catalogos a registro
insert into registro(nombre) values
    ('Entrada'),
    ('Salida'),
    ('Cierre manual');

--Introduccion de datos a persona
insert into persona (ci,nombre,segundo_nombre,primer_apellido,segundo_apellido) values
    ('4589210','Carlos','Alberto','Mendoza','Rojas'),
    ('5120394','María','Elena','Vargas','Paz'),
    ('4891023','Fernando',null,'Salazar','Justiniano'),
    ('5340912','Patricia','Isabel','Morales','Cuéllar'),
    ('4912834','Ricardo','José','Ortiz','Banzer'),
    ('6234891','Lucía',null,'Fernández','Gómez'),
    ('7891234','Andrés','Felipe','Mendoza','Fernández'),
    ('6789012','Daniela','Sofía','Castro','Vargas'),
    ('7123450','Sebastián',null,'Salazar','Ribera'),
    ('3981204','Jorge','Luis','Mamani','Quispe'),
    ('4120987','Roberto',null,'Chávez','Salazar'),
    ('3567120','Pedro','Antonio','Suárez','López'),
    ('4455667','Marcos','Vinicio','Condori','Ticona'),
    ('8912345','Sofía','Valentina','Ríos','Morales'),
    ('9123456','Diego',null,'Arce','Castillo'),
    ('7456123','Camila','Andrea','Torrico','Ortiz'),
    ('6543219','Mateo','Sebastián','Gutiérrez','Vega'),
    ('8123987','Valeria',null,'Paniagua','Cuéllar'),
    ('8345612','Rodrigo','Alejandro','Pérez','Lozano'),
    ('9012348','Natalia',null,'Guzmán','Siles'),
    ('7654321','Gabriel','Eduardo','Zeballos','Méndez'),
    ('8877665','Andrea','Carolina','Roca','Vaca'),
    ('9234561','Luis','Fernando','Aponte','Dorado'),
    ('8567890','Mariana',null,'Subirana','Pinto');

--Introduccion de datos a propietario
insert into propietario (id_persona,correo_electronico) 
	values
    (1,'carlos.mendoza@email.com'),
    (2,'maria.vargas@email.com'),
    (3,'fernando.salazar@email.com'),
    (4,'patricia.morales@email.com'),
    (5,'ricardo.ortiz@email.com');
	
--Introduccion de datos a visita
insert into visita (id_persona) 
	values
    (14),(15),(16),(17),(18),(19),(20),(21),(22),(23),(24);

--Introduccion de catalogos a guardia
insert into guardia (id_persona,estado,id_turno) 
	values
    (10,'Activo',1),
    (11,'Activo',2),
    (12,'Inactivo',3),
    (13,'Activo',3);

--Introduccion de datos a casa
insert into casa (num_de_casa,id_propietario) 
	values
    ('A-101',1),
    ('A-102',1),
    ('B-201',2),
    ('B-205',2),
    ('C-301',3),
    ('C-302',3),
    ('D-401',4),
    ('E-501',5);

--Introduccion de datos a autorizado
insert into autorizado (id_persona,num_de_casa,miembro) 
	values
    (6,'A-101','Esposa'),
    (7,'A-101','Hijo'),
    (8,'B-201','Hija'),
    (9,'C-301','Hijo');

--Introduccion de datos a permiso_qr
insert into permiso_qr (id_estado,num_de_casa,id_visita,id_autorizado,fecha_de_creacion,fecha_expiracion) 
	values
    (4,'A-101',14,null, now()-interval '48 hours', now()-interval '24 hours'),
    (4,'A-101',15,1, now()-interval '36 hours', now()-interval '12 hours'),
    (4,'B-205',16,null, now()-interval '30 hours', now()-interval '6 hours'),
    (4,'B-201',17,3, now()-interval '25 hours', now()-interval '1 hour'),
    (4,'C-301',18,null, now()-interval '20 hours', now()+interval '4 hours'),
    (4,'C-301',19,4, now()-interval '18 hours', now()+interval '6 hours'),
    (4,'D-401',20,null, now()-interval '15 hours', now()+interval '9 hours'),
    (4,'E-501',21,null, now()-interval '12 hours', now()+interval '12 hours'),
    (3,'A-101',22,1, now()-interval '3 hours', now()+interval '21 hours'),
    (3,'B-201',23,null, now()-interval '27 hours', now()-interval '3 hours'),
    (3,'A-101',14,2, now()-interval '1 hour', now()+interval '23 hours'),
    (1,'A-101',15,2, now()-interval '30 minutes', now()+interval '23 hours 30 minutes'),
    (1,'D-401',16,null, now()-interval '15 minutes', now()+interval '23 hours 45 minutes'),
    (2,'A-102',17,null, now()-interval '40 hours', now()-interval '16 hours'),
    (2,'B-201',18,3, now()-interval '28 hours', now()-interval '4 hours'),
    (1,'E-501',19,null, now()-interval '10 minutes', now()+interval '23 hours 50 minutes');
	
--Introduccion de datos a notificacion
insert into notificacion (id_qr,fecha_hora_envio,enviado) 
	values
    (1, now()-interval '48 hours',true),
    (2, now()-interval '36 hours',true),
    (3, now()-interval '30 hours',true),
    (4, now()-interval '25 hours',true),
    (5, now()-interval '20 hours',true),
    (6, now()-interval '18 hours',true),
    (7, now()-interval '15 hours',true),
    (8, now()-interval '12 hours',true),
    (9, now()-interval '3 hours',true),
    (10, now()-interval '27 hours',true),
    (11, now()-interval '1 hour',true),
    (12, now()-interval '30 minutes',true),
    (13, now()-interval '15 minutes',true),
    (14, now()-interval '40 hours',false),
    (15, now()-interval '28 hours',true),
    (16, now()-interval '10 minutes',true);

--Introduccion de datos a escaneo
insert into escaneo (id_qr,id_guardia,id_registro,fecha_hora) 
	values
    (1,10,1, now()-interval '47 hours'),
    (1,11,2, now()-interval '44 hours'),
    (2,10,1, now()-interval '35 hours'),
    (2,11,2, now()-interval '32 hours'),
    (3,12,1, now()-interval '29 hours'),
    (3,10,3, now()-interval '2 hours'),
    (4,11,1, now()-interval '24 hours 30 minutes'),
    (4,13,2, now()-interval '22 hours'),
    (5,10,1, now()-interval '19 hours'),
    (5,11,2, now()-interval '16 hours'),
    (6,11,1, now()-interval '17 hours'),
    (6,13,2, now()-interval '14 hours'),
    (7,10,1, now()-interval '14 hours'),
    (7,11,2, now()-interval '11 hours'),
    (8,11,1, now()-interval '11 hours'),
    (8,13,2, now()-interval '8 hours'),
    (9,11,1, now()-interval '2 hours 45 minutes'),
    (10,10,1, now()-interval '26 hours 30 minutes'),
    (11,11,1, now()-interval '45 minutes');


select 'persona' as tabla,count(*) as filas from persona
union all select 'permiso_qr',count(*) from permiso_qr
union all select 'notificacion',count(*) from notificacion
union all select 'escaneo',count(*) from escaneo;