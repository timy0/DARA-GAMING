use dara;

-- =====================================================
-- 1. ELIMINAR USUARIOS Y ROLES ANTERIORES
-- =====================================================

drop user if exists 'dara_admin'@'localhost';
drop user if exists 'dara_empleado'@'localhost';
drop user if exists 'dara_cliente'@'localhost';

drop role if exists 'rol_administrador';
drop role if exists 'rol_empleado';
drop role if exists 'rol_cliente';

-- =====================================================
-- 2. CREACION DE ROLES
-- =====================================================

create role 'rol_administrador';
create role 'rol_empleado';
create role 'rol_cliente';

-- =====================================================
-- 3. PRIVILEGIOS DEL ADMINISTRADOR
-- =====================================================

-- Control completo sobre la base de datos dara

grant all privileges on dara.* to 'rol_administrador';

-- =====================================================
-- 4. PRIVILEGIOS DEL EMPLEADO
-- =====================================================

-- Puede consultar, insertar y modificar el catalogo

grant select, insert, update on dara.videojuego to 'rol_empleado';
grant select, insert, update on dara.empresa to 'rol_empleado';
grant select, insert, update on dara.plataforma to 'rol_empleado';
grant select, insert, update on dara.genero to 'rol_empleado';
grant select, insert, update on dara.disponible to 'rol_empleado';
grant select, insert, update on dara.pertenece to 'rol_empleado';

-- Puede consultar las compras y resenas

grant select on dara.compra to 'rol_empleado';
grant select on dara.resena to 'rol_empleado';

-- Puede consultar informacion basica de los usuarios

grant select (id_usuario, nombre_usuario, correo_electronico,
fecha_registro, dni_empleado)
on dara.usuario to 'rol_empleado';

grant select on dara.empleado to 'rol_empleado';

-- =====================================================
-- 5. PRIVILEGIOS DEL CLIENTE
-- =====================================================

-- Solo puede consultar el catalogo de videojuegos

grant select on dara.videojuego to 'rol_cliente';
grant select on dara.empresa to 'rol_cliente';
grant select on dara.plataforma to 'rol_cliente';
grant select on dara.genero to 'rol_cliente';
grant select on dara.disponible to 'rol_cliente';
grant select on dara.pertenece to 'rol_cliente';

-- =====================================================
-- 6. CREACION DE USUARIOS
-- =====================================================

create user 'dara_admin'@'localhost'
identified by 'DaraAdmin_2026!';

create user 'dara_empleado'@'localhost'
identified by 'DaraEmpleado_2026!';

create user 'dara_cliente'@'localhost'
identified by 'DaraCliente_2026!';

-- =====================================================
-- 7. ASIGNACION DE ROLES A LOS USUARIOS
-- =====================================================

grant 'rol_administrador' to 'dara_admin'@'localhost';
grant 'rol_empleado' to 'dara_empleado'@'localhost';
grant 'rol_cliente' to 'dara_cliente'@'localhost';

-- =====================================================
-- 8. ACTIVACION DE LOS ROLES POR DEFECTO
-- =====================================================

set default role 'rol_administrador'
to 'dara_admin'@'localhost';

set default role 'rol_empleado'
to 'dara_empleado'@'localhost';

set default role 'rol_cliente'
to 'dara_cliente'@'localhost';

-- =====================================================
-- 9. COMPROBACION DE LOS PRIVILEGIOS
-- =====================================================

show grants for 'rol_administrador';
show grants for 'rol_empleado';
show grants for 'rol_cliente';

show grants for 'dara_admin'@'localhost'
using 'rol_administrador';

show grants for 'dara_empleado'@'localhost'
using 'rol_empleado';

show grants for 'dara_cliente'@'localhost'
using 'rol_cliente';

-- =====================================================
-- 10. COMPROBACION DE LOS USUARIOS CREADOS
-- =====================================================

select user, host
from mysql.user
where user in (
    'dara_admin',
    'dara_empleado',
    'dara_cliente'
);
