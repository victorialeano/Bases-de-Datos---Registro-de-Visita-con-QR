-- ============================================================================
-- SCRIPT 01: DEFINICIÓN DE ESTRUCTURA DE BASE DE DATOS
-- ============================================================================

drop table if exists escaneo cascade;
drop table if exists notificacion cascade;
drop table if exists permiso_qr cascade;
drop table if exists autorizado cascade;
drop table if exists casa cascade;
drop table if exists guardia cascade;
drop table if exists visita cascade;
drop table if exists propietario cascade;
drop table if exists persona cascade;
drop table if exists registro cascade;
drop table if exists estado cascade;
drop table if exists turno cascade;

create table turno (
    id_turno integer generated always as identity primary key,
    nombre_del_turno varchar(50) not null unique
);

create table estado (
    id_estado integer generated always as identity primary key,
    nombre varchar(30) not null unique
);

create table registro (
    id_registro integer generated always as identity primary key,
    nombre varchar(30) not null unique
);

create table persona (
    id_persona integer generated always as identity primary key,
    ci varchar(20) not null unique,
    nombre varchar(50) not null,
    segundo_nombre varchar(50),
    primer_apellido varchar(50) not null,
    segundo_apellido varchar(50)
);

create table propietario (
    id_persona integer primary key,
    correo_electronico varchar(120) not null unique,
    constraint chk_correo_formato check (correo_electronico like '%@%'),
    constraint fk_propietario_persona
        foreign key (id_persona)
        references persona (id_persona)
        on delete restrict
);

create table visita (
    id_persona integer primary key,
    constraint fk_visita_persona
        foreign key (id_persona)
        references persona (id_persona)
        on delete restrict
);

create table guardia (
    id_persona integer primary key,
    estado varchar(15) not null default 'Activo'
        check (estado in ('Activo', 'Inactivo')),
    id_turno integer not null,
    constraint fk_guardia_persona
        foreign key (id_persona)
        references persona (id_persona)
        on delete restrict,
    constraint fk_guardia_turno
        foreign key (id_turno)
        references turno (id_turno)
        on delete restrict
);

create table casa (
    num_de_casa varchar(20) primary key,
    id_propietario integer not null,
    constraint fk_casa_propietario
        foreign key (id_propietario)
        references propietario (id_persona)
        on delete restrict
);

create table autorizado (
    id_autorizado integer generated always as identity primary key,
    id_persona integer not null,
    num_de_casa varchar(20) not null,
    miembro varchar(40) not null,
    constraint uq_autorizado_casa unique (id_persona, num_de_casa),
    constraint fk_autorizado_persona
        foreign key (id_persona)
        references persona (id_persona)
        on delete restrict,
    constraint fk_autorizado_casa
        foreign key (num_de_casa)
        references casa (num_de_casa)
        on delete cascade
);

create table permiso_qr (
    id_qr integer generated always as identity primary key,
    id_estado integer not null default 1,
    num_de_casa varchar(20) not null,
    id_visita integer not null,
    id_autorizado integer,
    fecha_de_creacion timestamp not null default now(),
    fecha_expiracion timestamp not null default (now() + interval '24 hours'),
    constraint chk_vigencia_24h check (fecha_expiracion = fecha_de_creacion + interval '24 hours'),
    constraint fk_qr_estado
        foreign key (id_estado)
        references estado (id_estado)
        on delete restrict,
    constraint fk_qr_casa
        foreign key (num_de_casa)
        references casa (num_de_casa)
        on delete restrict,
    constraint fk_qr_visita
        foreign key (id_visita)
        references visita (id_persona)
        on delete restrict,
    constraint fk_qr_autorizado
        foreign key (id_autorizado)
        references autorizado (id_autorizado)
        on delete set null
);

create table notificacion (
    id_notificacion integer generated always as identity primary key,
    id_qr integer not null,
    fecha_hora_envio timestamp not null default now(),
    enviado boolean not null default true,
    constraint fk_notificacion_qr
        foreign key (id_qr)
        references permiso_qr (id_qr)
        on delete cascade
);

create table escaneo (
    id_escaneo integer generated always as identity primary key,
    id_qr integer not null,
    id_guardia integer not null,
    id_registro integer not null,
    fecha_hora timestamp not null default now(),
    constraint uq_qr_tipo_registro unique (id_qr, id_registro),
    constraint fk_escaneo_qr
        foreign key (id_qr)
        references permiso_qr(id_qr)
        on delete cascade,
    constraint fk_escaneo_guardia
        foreign key (id_guardia)
        references guardia (id_persona)
        on delete restrict,
    constraint fk_escaneo_registro
        foreign key (id_registro)
        references registro (id_registro)
        on delete restrict
);