# Sakila DVD Rental: SQL Data Exploration (MySQL)

A SQL project that explores the **Sakila sample database** (a fictional DVD rental business with 2 stores) to answer three business questions about **films, customers, and store performance**. It uses MySQL Workbench and covers filters, aggregates, multi-table joins, `LEFT JOIN`, `HAVING`, `CASE`, and subqueries.

> **Note:** Sakila is a standard sample database, not real company data. Treat the findings as a practice case study.

---

## Business questions

1. **Films and categories:** Which films and categories are rented the most, and which films or copies are never rented?
2. **Customers and countries:** Who are the top customers, and which countries bring in the most customers and rentals?
3. **Stores and returns:** How do the two stores compare, and are DVDs returned on time?

---

## Dataset

- **Source:** the Sakila sample database from MySQL (see Credits)
- **Size in this project:** 1,000 films, 4,581 inventory copies, 599 customers in 108 countries, 16,044 rentals, 16,044 payments totaling $67,406.56, and 2 stores
- **Main tables used:** `film`, `category`, `film_category`, `inventory`, `rental`, `payment`, `customer`, `address`, `city`, `country`, `store`
- The database itself is **not included** in this repository (see "How to run it").

---

## Key findings

### Question 1: Films and categories

**Task C: films per category.** Sports has the most films (74) and Music the fewest (51). The 16 categories add up to 1,000 films.

**Task E: rentals per category.**

| Category | Rentals |
|---|---|
| Sports | 1,179 |
| Animation | 1,166 |
| Action | 1,112 |
| Sci-Fi | 1,101 |
| Family | 1,096 |
| ... | ... |
| Horror | 846 |
| Travel | 837 |
| Music | 830 |

All 16 categories add up to **16,044**, matching the total number of rentals. Music has both the fewest films and the fewest rentals.

**Task D: most rented films.** Bucket Brotherhood leads with 34 rentals, followed by Rocketeer Mother (33) and five films tied at 32 (Forward Temple, Grit Clockwork, Juggler Hardly, Ridgemont Submarine, Scalawag Duck).

**Tasks F, G, H: catalog and stock gaps.**
- **42 films** have no copies in the inventory, so 958 films are stocked.
- Every stocked film was rented at least once (the check query returned no rows).
- Only **1 copy** was never rented (`inventory_id` 5, film 1, one of 8 copies of that film). Total copies are 4,581 and distinct rented copies are 4,580.

### Question 2: Customers and countries

**Task B: top customers by total paid.**

| Customer | Total paid |
|---|---|
| Karl Seal | $221.55 |
| Eleanor Hunt | $216.54 |
| Clara Shaw | $195.58 |
| Marion Snyder | $194.61 |
| Rhonda Kennedy | $194.61 |

Marion Snyder and Rhonda Kennedy tie at $194.61.

**Tasks I and J: top 10 countries.**

| Country | Customers | Rentals |
|---|---|---|
| India | 60 | 1,572 |
| China | 53 | 1,426 |
| United States | 36 | 968 |
| Japan | 31 | 825 |
| Mexico | 30 | 796 |
| Brazil | 28 | 748 |
| Russian Federation | 28 | 713 |
| Philippines | 20 | 568 |
| Turkey | 15 | 388 |
| Indonesia | 14 | 367 |

- The top 10 countries hold 315 of 599 customers (about **52.6%**) and 8,371 of 16,044 rentals (about **52.2%**).
- India and China alone hold 113 customers (about 18.9%) and 2,998 rentals (about 18.7%).
- The ranking is the same for customers and for rentals, so rentals follow customer numbers closely.

### Question 3: Stores and returns

**Tasks K and L: volume and revenue.**

| | Store 1 | Store 2 |
|---|---|---|
| Rentals | 7,923 | 8,121 |
| Revenue | $33,679.79 | $33,726.77 |
| Revenue per rental | about $4.25 | about $4.15 |

The stores are almost identical: Store 2 has about 2.5% more rentals, but revenue is split 49.97% / 50.03%. Total revenue ($67,406.56) matches the total of all payments.

**Tasks M and N: on-time returns.** A rental counts as **late** if it was kept longer than the film's `rental_duration`.

| | On time | Late | Late rate |
|---|---|---|---|
| **All stores** | 8,592 | 7,269 | 45.8% |
| **Store 1** | 4,209 | 3,622 | 46.3% |
| **Store 2** | 4,383 | 3,647 | 45.4% |

- 15,861 of the 16,044 rentals have a return date. The other **183** were not returned and were excluded.
- Almost half of returned rentals came back late, at both stores. The difference between the stores is small (under one percentage point).

---

## Screenshots

| Task | Screenshot |
|---|---|
| D: most rented films | <img width="275" height="236" alt="q1_top_films" src="https://github.com/user-attachments/assets/0be5fccc-d16e-410b-a2bc-834a53b31ff4" />
 |
| E: rentals per category | <img width="227" height="357" alt="q1_category_rentals" src="https://github.com/user-attachments/assets/7d450a4a-0436-4e09-91fa-c63946bad7e3" />
 |
| F: films with no stock | <img width="941" height="618" alt="q1_unstocked_films" src="https://github.com/user-attachments/assets/0d3e4e68-376b-4142-b46e-e294a4015efc" />
 |
| I: customers per country |<img width="278" height="238" alt="q2_customers_by_country" src="https://github.com/user-attachments/assets/dc001755-fde4-4115-87b3-f3f5a6a76acc" />
 |
| J: rentals per country | <img width="261" height="233" alt="q2_rentals_by_country" src="https://github.com/user-attachments/assets/ac2afccb-d0b5-4015-8bdf-a7d725905fa6" />
 |
| N: late returns by store | <img width="191" height="104" alt="q3_late_by_store" src="https://github.com/user-attachments/assets/a917a3c3-7511-406e-a33a-405e80a7397d" />
 |

All queries (tasks A to N, with comments) are in [sakila_queries.sql].

.

---

## Recommendations

These are hypotheses based on sample data and should be checked before acting on them.

1. **Review the 42 unstocked films.** Decide whether to buy copies or remove them from the catalog.
2. **Treat the customer base as concentrated.** About half of customers and rentals come from 10 countries, so marketing and stock choices could focus there.
3. **Look into late returns.** Almost half of returned rentals are late. Check whether late fees, reminders, or longer rental periods for certain films would help. Late fees are not in this dataset.
4. **No store-specific action is needed from this data.** Both stores perform very similarly on rentals, revenue, and late returns.
5. **Use category rankings for stock planning.** Sports, Animation, and Action lead in rentals, while Music and Travel trail.

---

## Limitations

- **Sample data.** Findings apply to this database only and are not real business results.
- **Rentals and revenue only.** There are no cost or profit figures, so nothing here says which category or store is profitable.
- **"Late" is a simple rule.** It compares days kept with the film's allowed rental days, using `DATEDIFF`, which counts calendar dates only and ignores the time of day.
- **183 rentals were not returned** and are left out of the late/on-time analysis.
- **Rankings with ties.** Some top-N lists include ties (for example, several films with 32 or 31 rentals), so which tied rows appear in a top 10 depends on the sort rule. Ties here are sorted alphabetically.
- **No time analysis.** Trends over time (by month or weekday) were not examined.
- **Descriptive only.** No statistical tests were run, so small differences (such as between the two stores) shouldn't be treated as meaningful.
- **Customer country is where the customer's address is,** not necessarily where the store is.

---

## How I checked the results

Each query was checked against a second number whenever possible. For example:
- Rentals per category add up to 16,044, the total in `rental`
- Store revenue adds up to $67,406.56, the sum of all payments
- Late plus on-time returns (15,861) match the number of rentals with a return date
- Customers per country add up to 599, across 108 countries
- Total copies (4,581) minus distinct rented copies (4,580) matches the 1 never-rented copy

---

## How to run it

1. Install MySQL and MySQL Workbench.
2. Download the Sakila sample database from MySQL's documentation site and run its two scripts (`sakila-schema.sql`, then `sakila-data.sql`), for example from the `mysql` command line using `SOURCE`.
3. Open `sakila_queries.sql` in Workbench and run the queries one by one.

---

## Skills used

`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `GROUP BY`, `HAVING`, aggregate functions (`COUNT`, `SUM`, `AVG`), inner joins (up to 5 tables), `LEFT JOIN` with `IS NULL`, `CASE`, subqueries, date functions (`DATEDIFF`), and result validation.

---

## Possible next steps

- Break late returns down by film, category, and customer
- Add revenue by category
- Look at rentals over time (by month and weekday)
- Replace `LIMIT` with window functions such as `RANK()` to handle ties
- Build an Excel or Power BI dashboard on top of these results

---

## Repository structure

```
├── README.md
├── sakila_queries.sql
└── images/
    ├── q1_top_films.png
    ├── q1_category_rentals.png
    ├── q1_unstocked_films.png
    ├── q2_customers_by_country.png
    ├── q2_rentals_by_country.png
    └── q3_late_by_store.png
```

---

## Credits

- **Dataset:** the Sakila sample database, provided by MySQL. The database files are not included here. Please see MySQL's documentation for its terms.

---

## Author

**Jitendriya Satyadarshi**
