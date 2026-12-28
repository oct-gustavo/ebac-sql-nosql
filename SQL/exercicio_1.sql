USE sakila;

-- 1.1. Filmes e suas respectivas categorias.
SELECT f.title AS filme, c.name AS categoria
FROM film AS f
JOIN film_category AS fc ON fc.film_id = f.film_id
JOIN category AS c ON c.category_id = fc.category_id
ORDER BY f.title, c.name;

-- 1.2. O LEFT JOIN inclui até os atores sem filmes cadastrados.
SELECT a.actor_id,
       a.first_name AS nome,
       a.last_name AS sobrenome,
       COUNT(fa.film_id) AS total_filmes
FROM actor AS a
LEFT JOIN film_actor AS fa ON fa.actor_id = a.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_filmes DESC, a.first_name, a.last_name, a.actor_id;

-- 1.3. Contar apenas os filmes com mais de 120 minutos por ator.
SELECT a.actor_id,
       a.first_name AS nome,
       a.last_name AS sobrenome,
       COUNT(fa.film_id) AS total_filmes
FROM actor AS a
JOIN film_actor AS fa ON fa.actor_id = a.actor_id
JOIN film AS f ON f.film_id = fa.film_id
WHERE f.length > 120
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_filmes DESC, a.first_name, a.last_name, a.actor_id;
