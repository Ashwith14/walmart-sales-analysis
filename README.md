# Walmart Sales Data Analysis

## Project Overview
This is an end-to-end data analysis project on Walmart's 10,000 sales records.
The project covers data cleaning in Python and business analysis using SQL.

---

## Project Files
| File | Description |
|------|-------------|
| `walmart.ipynb` | Python notebook — data cleaning and loading to PostgreSQL |
| `walmart_analysis.sql` | SQL queries — business problem analysis |

---

## Business Problems Solved
1. Payment methods — transaction count and quantity sold
2. Highest rated category per branch
3. Busiest day per branch based on transactions
4. Quantity sold per payment method
5. Min, Avg, Max rating per city and category
6. Category profit ranking from high to low
7. Most common payment method per branch
8. Sales shift analysis — Morning, Afternoon, Evening
9. Top 5 branches with highest revenue decline (2022 vs 2023)

---

## Technologies Used
- Python (pandas, sqlalchemy, psycopg2)
- PostgreSQL
- Jupyter Notebook
- Kaggle API

---

## How to Run This Project

### Step 1 — Install Python libraries
```
pip install pandas sqlalchemy psycopg2 kaggle
```

### Step 2 — Set up Kaggle API
- Download your kaggle.json from kaggle.com
- Place it in the .kaggle folder

### Step 3 — Run the Python Notebook
- Open walmart.ipynb in Jupyter Notebook
- Run all cells to clean and load data into PostgreSQL

### Step 4 — Run SQL Queries
- Open walmart_analysis.sql in pgAdmin
- Run the queries on the walmart__sales table

---

## Author
Created as a data analysis portfolio project.
