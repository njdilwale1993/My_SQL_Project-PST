use sakila;
show tables;

---Q1. Which actor has appeared in the most films?---
SELECT a.actor_id, a.first_name, a.last_name, COUNT(fa.film_id) AS film_count
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id
ORDER BY film_count DESC
LIMIT 1;

---Q2. Is 'Academy Dinosaur' movie available for rent from Store 1?---
SELECT i.inventory_id
FROM inventory i
JOIN film f ON i.film_id = f.film_id
WHERE f.title = 'Academy Dinosaur' AND i.store_id = 1;

SELECT i.inventory_id
FROM inventory i
JOIN film f ON i.film_id = f.film_id
WHERE f.title = 'Academy Dinosaur' AND i.store_id = 1
AND i.inventory_id NOT IN (
    SELECT inventory_id FROM rental WHERE return_date IS NULL
);
---Q3. Insert a record to represent Mary Smith renting 'Academy Dinosaur' from Mike Hillery at Store 1 today.---
INSERT INTO rental (rental_date, inventory_id, customer_id, return_date, staff_id)
VALUES (
    CURRENT_TIMESTAMP,
    (SELECT inventory_id FROM inventory i 
     JOIN film f ON i.film_id = f.film_id 
     WHERE f.title = 'Academy Dinosaur' AND i.store_id = 1 
     LIMIT 1),
    (SELECT customer_id FROM customer WHERE first_name = 'Mary' AND last_name = 'Smith'),
    NULL,
    (SELECT staff_id FROM staff WHERE first_name = 'Mike' AND last_name = 'Hillery')
);

---Q4. When is 'Academy Dinosaur' due?---

SELECT rental_duration
FROM film
WHERE title = 'Academy Dinosaur';


---Q5. What is the average length of films by category?---

SELECT c.name AS category, AVG(f.length) AS avg_length
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;

---Q6. Which film categories are long?---

WITH avg_length_all AS (
    SELECT AVG(length) AS avg_length FROM film
)
SELECT c.name AS category, AVG(f.length) AS avg_length
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
HAVING AVG(f.length) > (SELECT avg_length FROM avg_length_all);


---Q7. How much business, in dollars, did each store bring in?---
SELECT s.store_id, SUM(p.amount) AS total_revenue
FROM payment p
JOIN staff st ON p.staff_id = st.staff_id
JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id;

---Q8. Display for each store its store ID, city, and country.---

SELECT s.store_id, ci.city, co.country
FROM store s
JOIN address a ON s.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id;

---Q.9 List the top five genres in gross revenue in descending order.---
SELECT c.name AS category, SUM(p.amount) AS revenue
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY revenue DESC
LIMIT 5;