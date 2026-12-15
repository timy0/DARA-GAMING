use dara;

-- 1. Mostrar videojuegos ordenados por precio
select titulo, precio, pegi
from videojuego
order by precio asc;

-- 2. Videojuegos entre 20 y 60 euros
select titulo, precio
from videojuego
where precio between 20 and 60
order by precio asc;

-- 3. Videojuegos PEGI 16 por menos de 60 euros
select titulo, precio, pegi
from videojuego
where pegi = '16' and precio < 60
order by precio asc;

-- 4. Buscador de videojuegos por titulo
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