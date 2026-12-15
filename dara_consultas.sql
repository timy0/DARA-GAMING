-- 1. Ordenar videojuegos por precio 
select titulo, precio, pegi 
from videojuego 
order by precio asc; 
 
-- 2. Videojuegos entre 20 y 60 euros 
select titulo, precio 
from videojuego 
where precio between 20 and 60 
order by precio asc; 
 
-- 3. PEGI 16 por menos de 60 euros 
select titulo, precio, pegi 
from videojuego 
where pegi = '16' and precio < 60 
order by precio asc; 
 
-- 4. Buscar videojuegos por titulo 
select titulo, precio 
from videojuego 
where titulo like '%Red%'; 
 
-- 5. Videojuegos lanzados a partir de 2022 
select titulo, fecha_lanzamiento, precio 
from videojuego 
where fecha_lanzamiento >= '2022-01-01' 
order by fecha_lanzamiento desc, precio asc; 
 
-- 6. Combinar varias condiciones 
select titulo, precio, pegi 
from videojuego 
where (precio < 30 or precio > 60) 
and pegi in ('16', '18') 
order by precio desc; 

-- 7. Numero total de videojuegos 
select count(*) as total_videojuegos 
from videojuego; 
 
-- 8. Precio medio, minimo y maximo 
select round(avg(precio), 2) as precio_medio, 
 min(precio) as precio_minimo, 
 max(precio) as precio_maximo 
from videojuego; 
 
 

-- 13. Desarrolladora y editora de cada videojuego 
select v.titulo, 
 d.nombre_comercial as desarrolladora, 
 e.nombre_comercial as editora 
from videojuego v 
inner join empresa d on v.id_desarrolladora = d.id_empresa 
inner join empresa e on v.id_editora = e.id_empresa 
order by v.titulo; 
 
-- 14. Videojuegos disponibles para PS5 
select v.titulo, v.precio, p.nombre 
from videojuego v 
inner join disponible d on v.id_videojuego = d.id_videojuego 
inner join plataforma p on d.id_plataforma = p.id_plataforma 
where p.nombre = 'PS5' 
order by v.precio asc; 
 
-- 15. Videojuegos del genero Accion 
select v.titulo, v.precio, g.nombre_genero 
from videojuego v 
inner join pertenece p on v.id_videojuego = p.id_videojuego 
inner join genero g on p.id_genero = g.id_genero 
where g.nombre_genero = 'Acción' 
order by v.precio asc; 
 
-- 16. Historial de compras 
select u.nombre_usuario, v.titulo, 
 c.fecha_compra, c.precio_pagado 
from compra c 
inner join usuario u on c.id_usuario = u.id_usuario 
inner join videojuego v on c.id_videojuego = v.id_videojuego 
order by c.fecha_compra desc;
