-- ============================================================================
-- SCRIPT 03: 12 CONSULTAS SQL 
-- ============================================================================

-- consulta 1
select
    id_persona,
    ci,
    upper(primer_apellido)||', '||initcap(concat_ws(' ',nombre,segundo_nombre)) as nombre_formateado,
    coalesce(segundo_apellido,'Sin segundo apellido') as segundo_apellido
from persona
order by primer_apellido asc,nombre asc;

-- consulta 2
select
    id_qr,
    num_de_casa,
    id_estado,
    to_char(fecha_de_creacion,'DD/MM/YYYY HH24:MI') as fecha_creacion,
    to_char(fecha_expiracion,'DD/MM/YYYY HH24:MI') as fecha_expiracion
from permiso_qr
where num_de_casa='A-101'
order by fecha_de_creacion desc;

-- consulta 3
select
    id_notificacion,
    id_qr,
    to_char(fecha_hora_envio,'DD/MM/YYYY HH24:MI') as intento_envio,
    enviado
from notificacion
where enviado=false;

-- consulta 4
select
    pq.id_qr,
    pq.num_de_casa as casa,
    concat_ws(' ',p_vis.nombre,p_vis.primer_apellido) as visitante,
    p_vis.ci as ci_visitante,
    case
        when pq.id_autorizado is null then 'Propietario Titular'
        else 'Familiar ('||a.miembro||'): '||concat_ws(' ',p_aut.nombre,p_aut.primer_apellido)
    end as emitido_por,
    e.nombre as estado_actual
from permiso_qr pq
inner join estado e on pq.id_estado=e.id_estado
inner join visita v on pq.id_visita=v.id_persona
inner join persona p_vis on v.id_persona=p_vis.id_persona
left join autorizado a on pq.id_autorizado=a.id_autorizado
left join persona p_aut on a.id_persona=p_aut.id_persona
order by pq.id_qr;

-- consulta 5
select
    pq.num_de_casa as casa,
    pq.id_qr,
    concat_ws(' ',p_vis.nombre,p_vis.primer_apellido) as visitante,
    to_char(es.fecha_hora,'DD/MM/YYYY HH24:MI') as hora_entrada,
    extract(hour from age(now(),es.fecha_hora))::integer as horas_dentro,
    case
        when now()>pq.fecha_expiracion then 'EXCEDIDO (>24h) - Requiere Cierre Manual'
        else 'En tiempo vigente'
    end as alerta_garita
from permiso_qr pq
inner join estado e on pq.id_estado=e.id_estado
inner join visita v on pq.id_visita=v.id_persona
inner join persona p_vis on v.id_persona=p_vis.id_persona
inner join escaneo es on pq.id_qr=es.id_qr
inner join registro r on es.id_registro=r.id_registro
where e.nombre='Dentro'
  and r.nombre='Entrada'
order by horas_dentro desc;

-- consulta 6
select
    c.num_de_casa,
    concat_ws(' ',p.nombre,p.primer_apellido) as propietario,
    pr.correo_electronico
from casa c
inner join propietario pr on c.id_propietario=pr.id_persona
inner join persona p on pr.id_persona=p.id_persona
left join permiso_qr pq on c.num_de_casa=pq.num_de_casa
where pq.id_qr is null;

-- consulta 7
select
    es.id_escaneo,
    pq.num_de_casa as casa,
    r.nombre as tipo_registro,
    to_char(es.fecha_hora,'DD/MM/YYYY HH24:MI') as fecha_hora,
    concat_ws(' ',p_gua.nombre,p_gua.primer_apellido) as guardia,
    g.estado as estado_guardia,
    t.nombre_del_turno as turno
from escaneo es
inner join permiso_qr pq on es.id_qr=pq.id_qr
inner join registro r on es.id_registro=r.id_registro
inner join guardia g on es.id_guardia=g.id_persona
inner join persona p_gua on g.id_persona=p_gua.id_persona
inner join turno t on g.id_turno=t.id_turno
order by es.fecha_hora desc;

-- consulta 8
select
    e.nombre as estado,
    count(pq.id_qr) as cantidad_permisos
from estado e
left join permiso_qr pq on e.id_estado=pq.id_estado
group by e.nombre
order by cantidad_permisos desc;

-- consulta 9
select
    concat_ws(' ',p.nombre,p.primer_apellido) as guardia,
    g.estado,
    count(es.id_escaneo) as total_escaneos,
    round(100.0*count(es.id_escaneo)/nullif((select count(*) from escaneo),0),1) as porcentaje
from guardia g
inner join persona p on g.id_persona=p.id_persona
left join escaneo es on g.id_persona=es.id_guardia
group by p.nombre,p.primer_apellido,g.estado
order by total_escaneos desc;

-- consulta 10
select
    c.num_de_casa,
    concat_ws(' ',p.nombre,p.primer_apellido) as propietario,
    count(pq.id_qr) as total_permisos
from casa c
inner join propietario pr on c.id_propietario=pr.id_persona
inner join persona p on pr.id_persona=p.id_persona
inner join permiso_qr pq on c.num_de_casa=pq.num_de_casa
group by c.num_de_casa,p.nombre,p.primer_apellido
having count(pq.id_qr)>=2
order by total_permisos desc;

-- consulta 11
select
    p.id_persona,
    p.ci,
    concat_ws(' ',p.nombre,p.primer_apellido) as visitante_frecuente
from persona p
where p.id_persona in (
    select id_visita
    from permiso_qr
    group by id_visita
    having count(*)>1
)
order by p.primer_apellido;

-- consulta 12
select
    pq.num_de_casa as casa,
    count(*) as permisos_emitidos,
    to_char(max(pq.fecha_de_creacion),'DD/MM/YYYY HH24:MI') as ultimo_qr_creado,
    case
        when count(*)>=4 then 'Tráfico Alto de Visitas'
        else 'Tráfico Moderado (Sobre el promedio)'
    end as clasificacion_trafico
from permiso_qr pq
group by pq.num_de_casa
having count(*)>(
    select avg(conteo)
    from (
        select count(*) as conteo
        from permiso_qr
        group by num_de_casa
    ) as sub_promedios
)
order by permisos_emitidos desc;