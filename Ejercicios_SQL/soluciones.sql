# Nivel 1 · Mirar la tabla
## 1. Muestra cinco filas de prestamos con las columnas prestamo_id, socio_id, libro_id y fecha_prestamo.

SELECT  prestamo_id, socio_id, libro_id, fecha_prestamo
FROM `seraphic-gate-384304.Bliblioteca.prestamos` 
LIMIT 5

## 2. ¿Cuántos libros hay en el catálogo?
SELECT COUNT(*) AS total_libros
FROM `seraphic-gate-384304.Bliblioteca.Libros`

## 3. ¿Cuántos socios están activos?
SELECT COUNT(*) AS total_socios
FROM `seraphic-gate-384304.Bliblioteca.socios`
WHERE activo = TRUE

# Nivel 2 · Filas y personas
## 4. ¿Cuántos préstamos tiene «Dune»? ¿Cuántas personas distintas lo pidieron?
SELECT COUNT(*) AS prestamos_dune, count(distinct(socio_id)) AS total_socios
FROM `seraphic-gate-384304.Bliblioteca.prestamos` AS P
left join `seraphic-gate-384304.Bliblioteca.Libros` AS L on P.libro_id = L.libro_id
where titulo = "Dune"

## 5. Haz lo mismo para «Emma». ¿Coinciden los dos números? ¿Por qué sí o por qué 'no'?
SELECT COUNT(*) AS prestamos_dune, count(distinct(socio_id)) AS total_socios
FROM `seraphic-gate-384304.Bliblioteca.prestamos` AS P
left join `seraphic-gate-384304.Bliblioteca.Libros` AS L on P.libro_id = L.libro_id
where titulo = "Emma"
-- No coinciden. Existe diferencia entre la candidad de veces que se pidio cada libro y el numero de personas distintas.
SELECT 
  L.titulo, COUNT(*) AS prestamos_dune, 
  count(distinct(socio_id)) AS total_socios, 
  ROUND(count(*) / count(distinct(socio_id)), 0) AS prestamosXsocios
FROM `seraphic-gate-384304.Bliblioteca.prestamos` AS P
left join `seraphic-gate-384304.Bliblioteca.Libros` AS L on P.libro_id = L.libro_id
where titulo = "Dune" or titulo = "Emma"
group by titulo

## 6. ¿Cuántas filas tiene la tabla prestamos en total? ¿Y cuántos socios distintos aparecen en ella?
SELECT COUNT(*) AS prestamos, count(distinct(socio_id)) AS total_socios
FROM `seraphic-gate-384304.Bliblioteca.prestamos` AS P
left join `seraphic-gate-384304.Bliblioteca.Libros` AS L on P.libro_id = L.libro_id

# Nivel 3 · Indicadores y cortes
## 7. Préstamos por libro: los cinco libros más prestados, con su título.
SELECT L.titulo, count(*) AS total_prestamos
FROM `seraphic-gate-384304.Bliblioteca.Libros` AS L
left join `seraphic-gate-384304.Bliblioteca.prestamos` AS P on L.libro_id = P.libro_id
group by L.titulo
order by total_prestamos desc
limit 5

## 8. Préstamos por categoría. Necesitarás unir prestamos con libros.
SELECT L.categoria, count(*) AS total_prestamos
FROM `seraphic-gate-384304.Bliblioteca.Libros` AS L
left join `seraphic-gate-384304.Bliblioteca.prestamos` AS P on L.libro_id = P.libro_id
group by L.categoria
order by total_prestamos desc

## 9. Préstamos por mes.
SELECT EXTRACT(YEAR FROM fecha_prestamo) AS anio, EXTRACT(MONTH FROM fecha_prestamo) AS mes, count(*) AS total_prestamos
FROM `seraphic-gate-384304.Bliblioteca.prestamos`
group by anio, mes

## 10. ¿Cuántos préstamos siguen abiertos, es decir, sin fecha de devolución?
SELECT count(*) AS prestamos_abiertos
FROM `seraphic-gate-384304.Bliblioteca.prestamos`
WHERE fecha_devolucion IS NULL

# Nivel 4 · Calidad de datos (escena 3)
## 11. En prestamos_abril, ¿hay filas repetidas? Encuentra los prestamo_id que aparecen más de una vez.
SELECT prestamo_id, count(prestamo_id) AS repetido
FROM `seraphic-gate-384304.Bliblioteca.prestamos_abril`
group by prestamo_id
having count(prestamo_id) > 1

## 12. ¿Cuántos préstamos de «Dune» hay en abril contando todas las filas? ¿Y contando cada préstamo una sola vez? Compara con el promedio mensual de enero a marzo.
SELECT COUNT (*) AS total_prestamos, COUNT(distinct(P.prestamo_id)) AS prestamos_no_rep
FROM `seraphic-gate-384304.Bliblioteca.prestamos_abril` AS P
left join `seraphic-gate-384304.Bliblioteca.Libros` AS L on P.libro_id = L.libro_id
where L.titulo = "Dune";

## 13. Las fechas de abril llegaron como texto, en formato dd/mm/aaaa. Conviértelas a fecha real y cuenta los préstamos de abril por semana.
SELECT EXTRACT(week FROM fecha_prestamo) AS Semana, count(*)
FROM `seraphic-gate-384304.Bliblioteca.prestamos_abril` AS P
group by Semana

