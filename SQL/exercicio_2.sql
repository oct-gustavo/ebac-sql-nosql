USE sakila;

-- 2.1. Cada combinação de filme e categoria corresponde a uma linha.
SELECT COUNT(*) AS total_filmes_categorias
FROM film AS f
JOIN film_category AS fc ON fc.film_id = f.film_id
JOIN category AS c ON c.category_id = fc.category_id;

-- 2.2. A consulta 1.2 retorna uma linha por ator cadastrado.
SELECT COUNT(*) AS total_atores
FROM actor;

-- 2.3. Cada ator entra uma única vez, mesmo com vários filmes acima de 120 minutos.
SELECT COUNT(DISTINCT a.actor_id) AS total_atores
FROM actor AS a
JOIN film_actor AS fa ON fa.actor_id = a.actor_id
JOIN film AS f ON f.film_id = fa.film_id
WHERE f.length > 120;
