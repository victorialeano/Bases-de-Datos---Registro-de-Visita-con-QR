-- ============================================================================
-- SCRIPT 06: 3 OPERACIONES DEL NEGOCIO Y VISTA POR ROL 
-- ============================================================================

-- ----------------------------------------------------------------------------
-- operación 1: emitir un nuevo permiso qr y registrar su notificación de correo
-- ----------------------------------------------------------------------------
insert into permiso_qr (id_estado, num_de_casa, id_visita, id_autorizado)
values (1, 'A-101', 14, 1);

insert into notificacion (id_qr, fecha_hora_envio, enviado)
values ((select max(id_qr) from permiso_qr), now(), true);

-- verificación operación 1:
select pq.id_qr, pq.num_de_casa,e.nombre as estado,n.enviado,n.fecha_hora_envio
from permiso_qr pq
join estado e on pq.id_estado = e.id_estado
join notificacion n on pq.id_qr = n.id_qr
where pq.id_qr=(select max(id_qr) from permiso_qr);

-- ----------------------------------------------------------------------------
-- operación 2: registrar entrada en garita para el qr 12 (pendiente -> dentro)
-- ----------------------------------------------------------------------------
insert into escaneo (id_qr, id_guardia, id_registro, fecha_hora)
values (12, 10, 1, now());

update permiso_qr
set id_estado = (select id_estado from estado where nombre = 'Dentro')
where id_qr = 12;

-- verificación operación 2:
select pq.id_qr, e.nombre as estado_actual, es.fecha_hora as hora_entrada
from permiso_qr pq
join estado e on pq.id_estado = e.id_estado
join escaneo es on pq.id_qr = es.id_qr
where pq.id_qr = 12;

-- ----------------------------------------------------------------------------
-- operación 3: ejecutar cierre manual por exceso de 24h en qr 10 (regla 16)
-- ----------------------------------------------------------------------------
insert into escaneo (id_qr, id_guardia, id_registro, fecha_hora)
values (10, 10, 3, now());

update permiso_qr
set id_estado = (select id_estado from estado where nombre = 'Finalizado')
where id_qr = 10;

-- verificación operación 3:
select pq.id_qr, pq.num_de_casa, e.nombre as estado_final, r.nombre as ultimo_movimiento, es.fecha_hora
from permiso_qr pq
join estado e on pq.id_estado = e.id_estado
join escaneo es on pq.id_qr = es.id_qr
join registro r on es.id_registro = r.id_registro
where pq.id_qr = 10;

-- ----------------------------------------------------------------------------
-- vista para rol de guardia en garita (sección d3)
-- expone solo los permisos activos ('pendiente' o 'dentro') y oculta correos
-- privados de los propietarios e historial de permisos ya finalizados/expirados.
-- ----------------------------------------------------------------------------
create or replace view v_garita_permisos_activos as
select 
    pq.id_qr,
    pq.num_de_casa as casa,
    concat_ws(' ', p_vis.nombre, p_vis.primer_apellido) as visitante,
    p_vis.ci as ci_visitante,
    e.nombre as estado_qr,
    to_char(pq.fecha_expiracion, 'DD/MM/YYYY HH24:MI') as valido_hasta,
    case 
        when now() > pq.fecha_expiracion then 'EXCEDIDO (>24h)'
        else 'VIGENTE'
    end as control_tiempo
from permiso_qr pq
inner join estado e on pq.id_estado = e.id_estado
inner join visita v on pq.id_visita = v.id_persona
inner join persona p_vis on v.id_persona = p_vis.id_persona
where e.nombre in ('Pendiente', 'Dentro');

-- consultar la vista:
select * from v_garita_permisos_activos order by casa;