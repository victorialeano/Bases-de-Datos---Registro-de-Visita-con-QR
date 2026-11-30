-- ============================================================================
-- SCRIPT 04: MANIPULACIÓN DE DATOS (INSERT, UPDATE, DELETE) 
-- ============================================================================
-- 1.Registrar nuevo visitante y emitirle un permiso QR
-- select antes:
select count(*) as total_personas_antes from persona;

insert into persona (ci,nombre,segundo_nombre,primer_apellido,segundo_apellido)
values ('9988776','Esteban',null,'Alarcón','Méndez');

insert into visita (id_persona)
values ((select id_persona
         from persona
         where ci='9988776'));

-- select después:
select id_persona,ci,nombre,primer_apellido
from persona
where ci='9988776';

-- 2.Actualizar estado laboral de un guardia
-- select antes:
select g.id_persona,p.nombre,p.primer_apellido,g.estado
from guardia g
join persona p 
on g.id_persona=p.id_persona
where g.id_persona=11;

update guardia
set estado='Inactivo'
where id_persona=11;

-- select después:
select g.id_persona,p.nombre,p.primer_apellido,g.estado
from guardia g
join persona p 
on g.id_persona=p.id_persona
where g.id_persona=11;

-- 3.Revocar autorización de un familiar que ya no reside
-- select antes:
select * from autorizado
where id_autorizado=4;

delete from autorizado
where id_autorizado=4;

-- select después:
select * from autorizado where id_autorizado=4;
select id_qr,num_de_casa,id_autorizado 
from permiso_qr 
where id_qr=6;