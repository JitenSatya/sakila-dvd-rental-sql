-- Sakila DVD Rental: SQL practice and project queries
Use sakila;
-- Task A: customer name and amount for each payment (join)
SELECT c.first_name, c.last_name, p.amount as total_paid FROM customer c
join payment p
on c.customer_id = p.customer_id;
-- Task B: top 5 customers by total amount paid
SELECT c.customer_id, c.first_name, c.last_name, sum(p.amount) as total_paid FROM customer c
join payment p
on c.customer_id = p.customer_id
group by c.first_name, c.last_name, c.customer_id
order by total_paid desc
limit 5;
-- Task C: number of films per category
select c.name, count(f.film_id) as total 
from category c join film_category f 
on c.category_id = f.category_id
group by c.name 
order by total desc, name ;
-- Task D: top 10 most rented films (joins rental -> inventory -> film); ties sorted A-Z
Select f.film_id, f.title, count(r.rental_id) as total from rental r
join inventory i on r.inventory_id = i.inventory_id
join film f on f.film_id = i.film_id
group by f.film_id, f.title
order by total desc, f.title limit 10;
-- Task E: total rentals per category
Select c.category_id, c.name, count(r.rental_id) as total from category c
join film_category f on c.category_id = f.category_id
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by c.category_id, c.name
order by total desc, c.name;
-- Task F: films with no copies in inventory (LEFT JOIN + HAVING)
Select f.film_id, f.title, count(i.film_id) as copies from film f left join
inventory i on f.film_id = i.film_id
group by f.film_id, f.title
having copies = 0;
-- Task G: films with stock never rented (result: none)
Select f.film_id, f.title, count(distinct i.inventory_id) as copies, count(r.rental_id) as rented from film f 
left join inventory i on f.film_id = i.film_id
left join rental r on i.inventory_id = r.inventory_id
group by f.film_id, f.title
having copies >= 1 and rented = 0;
-- Task H: copies never rented (LEFT JOIN + IS NULL)
-- Result: 1 copy (inventory_id 5, film_id 1)
use sakila;
Select i.inventory_id, i.film_id, r.rental_id from inventory i
left join rental r on i.inventory_id = r.inventory_id
where r.rental_id is null;
-- Check: total copies (4,581) minus distinct rented copies (4,580) = 1
SELECT COUNT(*) FROM inventory;
SELECT COUNT(DISTINCT inventory_id) FROM rental;
-- Task I: customers per country, top 10
Select co.country_id, co.country, count(c.customer_id) as total from customer c 
join address a on c.address_id = a.address_id
join city ci on a.city_id = ci.city_id
join country co on ci.country_id = co.country_id 
group by co.country_id, co.country
order by total desc, co.country limit 10;
-- Task J: rentals per country, top 10
Select co.country_id, co.country, count(r.rental_id) as total from customer c 
join address a on c.address_id = a.address_id
join city ci on a.city_id = ci.city_id
join country co on ci.country_id = co.country_id 
join rental r on c.customer_id = r.customer_id
group by co.country_id, co.country
order by total desc, co.country limit 10;
-- Task K: rentals per store
Select i.store_id, count(r.rental_id) as rentals from inventory i
join rental r on i.inventory_id = r.inventory_id
group by i.store_id ;
-- Task L: revenue per store
Select i.store_id, sum(p.amount) as revenue from rental r
join inventory i on i.inventory_id = r.inventory_id
join payment p on r.rental_id = p.rental_id
group by i.store_id ;
-- Task M: late vs on-time returns (CASE + subquery)
Select label, count(label) as rentals from(
Select r.rental_id, f.title, datediff(r.return_date, r.rental_date) as days_kept, f.rental_duration as allowed,
case 
when datediff(r.return_date, r.rental_date) > f.rental_duration then "Late" 
else "On time"
end as label
 from rental r
join inventory i on i.inventory_id = r.inventory_id
join film f on i.film_id = f.film_id
where r.return_date is not null) t
group by label;
-- Task N: late vs on-time returns by store
Select t.store_id, label, count(label) as rentals from(
Select s.store_id, r.rental_id, f.title, datediff(r.return_date, r.rental_date) as days_kept, f.rental_duration as allowed,
case 
when datediff(r.return_date, r.rental_date) > f.rental_duration then "Late" 
else "On time"
end as label
 from rental r
join inventory i on i.inventory_id = r.inventory_id
join film f on i.film_id = f.film_id
join store s on i.store_id = s.store_id
where r.return_date is not null) t
group by t.store_id, label;
