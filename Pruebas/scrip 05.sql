-- ============================================================================
-- SCRIPT 05: PRUEBAS DE INTEGRIDAD RECHAZADAS POR POSTGRESQL
-- ============================================================================

-- prueba 1
insert into escaneo (id_qr,id_guardia,id_registro)
values (1,10,1);

-- prueba 2
insert into propietario (id_persona,correo_electronico)
values (14,'correo_sin_arroba.com');

-- prueba 3
delete from persona
where id_persona=10;