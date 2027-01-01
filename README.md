# RetailIQ: Is Maison Belle Actually Making Money?

Orders are coming in at Maison Belle, but the founder doesn't know which products, customers and regions are really profitable. I played the role of her Business Intelligence Analyst and dug through four years of sales to find out.

*Maison Belle is a fictional company. The data is Tableau's Sample Superstore dataset.*

## What I found

- The business is growing: sales rose about 51% from 2023 to 2026.
- Order lines discounted by more than 20% lost about $136K in total.
- Furniture keeps only $2.60 of every $100 in sales. Tables and Bookcases lose money.
- The Central region has the lowest margin (7.9%) and the highest average discount (24.1%).
- High sales don't always mean profit: four of the ten best-selling products made no money.

My main suggestion is to limit discounts to 20% unless there's a clear reason. The full reasoning, including what the data can't tell us, is in the [recommendations report](docs/recommendations.md).

## Dashboard

### Executive overview
![Executive overview](images/executive_overview.png)

### Discounts and profit
![Discounts and profit](images/discounts.png)

### Customers
![Customers](images/customers.png)

### Regions
![Regional performance](images/regions.png)

## How I built it

| Step | Tool |
|---|---|
| Explore and clean the data | Python, pandas |
| Store and question it | PostgreSQL, SQL |
| Build the dashboard | Power BI, DAX |
| Track my work | Git, GitHub |

![Database schema](images/database_schema.png)

## Explore the project

- [Business requirements](docs/requirements.md)
- [Data dictionary](docs/data_dictionary.md)
- [Cleaning script](scripts/clean_data.py)
- [SQL questions](sql/02_business_questions.sql)
- [Power BI file](powerbi/RetailIQ.pbix)

## Run it yourself

1. Download the Sample Superstore file from [Tableau](https://public.tableau.com/app/learn/sample-data) into `data/raw/`.
2. Install the packages with `pip install -r requirements.txt`.
3. Create the folder `data/processed`, then run `python scripts/clean_data.py`.
4. In PostgreSQL, run `sql/01_create_table.sql` and import the cleaned CSV into `orders`.
