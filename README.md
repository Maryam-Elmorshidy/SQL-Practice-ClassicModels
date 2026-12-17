# 🗄️ SQL Practice – ClassicModels

![SQL Server](https://img.shields.io/badge/SQL%20Server-Express-CC2927?logo=microsoftsqlserver&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter&logoColor=white)
![Status](https://img.shields.io/badge/Questions-30%20solved-2ea44f)

30 SQL exercises, from basic `SELECT` queries to CTEs and subqueries, solved on the **ClassicModels** sample database (a model-car retailer) using **SQL Server Express** and **Jupyter Notebook** with SQL Magic (`ipython-sql`).

> **Note:** ClassicModels is a public sample database. The practice questions were generated with the help of ChatGPT, based on the database relationships. All the SQL solutions are written by me.

---

## 🗺️ Database Schema

![ERD](ERD_ClassicModels.png)

The database contains customers, orders, order details, products, product lines, payments, employees and offices.

---

## 📚 What's Inside

| Level | Topic | Questions |
|:-----:|-------|:---------:|
| 1 | Basic SQL: `SELECT`, `WHERE`, `ORDER BY` | 1 – 5 |
| 2 | Aggregate functions: `GROUP BY`, `SUM`, `AVG`, `COUNT` | 6 – 10 |
| 3 | `JOIN`s across multiple tables | 11 – 18 |
| 4 | Business analysis: top-N, `HAVING`, revenue by month and country | 19 – 25 |
| 5 | Subqueries and CTEs | 26 – 30 |

---

## 💡 Highlights

- 💰 Total revenue per product, country and city (`quantityOrdered * priceEach`)
- 🏆 Top 5 best-selling products and top 5 countries by revenue
- 👥 Top 10 customers by total purchase value
- 📅 Month with the highest revenue (November 2003)
- 🔍 Customers who never placed an order, solved **two ways**: `LEFT JOIN ... IS NULL` and `NOT EXISTS`
- 📈 Products and customers above the average, using **CTEs** and subqueries
- 👔 Employees who supervise others (self-referencing table)

---

## 🛠️ Tools

- SQL Server Express
- Jupyter Notebook
- `ipython-sql` (SQL Magic), `SQLAlchemy`, `pyodbc`

---

## 📁 Repository Structure

```
sql-classicmodels-practice/
├── README.md
├── SQL_ClassicModels.ipynb      # the notebook with queries and results
├── SQL_ClassicModels.pdf        # PDF version for quick viewing
├── Solutions_SQL_ClassicModels.sql        # all queries in one file
└── ERD_ClassicModels.png          # database relationships
```

---

## ▶️ How to Run

1. Restore the ClassicModels database in SQL Server.
2. Install the requirements:
   ```bash
   pip install ipython-sql sqlalchemy pyodbc
   ```
3. Open `SQL_ClassicModels.ipynb` and replace the connection string in the first cells with your own server name.
4. Run the notebook.

> 📝 For readability, long results are limited to the first 10 rows in the notebook.

---

## 🌱 What I Practiced

Joining several tables, grouping and aggregating data, filtering groups with `HAVING`, writing readable CTEs, and comparing different solutions for the same problem.
