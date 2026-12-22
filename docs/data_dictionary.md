# Data Dictionary (Orders sheet)

Each row is one product line within an order.

| Column | Meaning | Type |
|---|---|---|
| Row ID | Unique number for each row | Whole number |
| Order ID | Identifies an order; repeats if it has several products | Text |
| Order Date | Date the order was placed | Date |
| Ship Date | Date the order was shipped | Date |
| Ship Mode | Delivery option chosen | Text |
| Customer ID | Unique code for a customer | Text |
| Customer Name | Customer's name | Text |
| Segment | Type of customer, such as Consumer or Corporate | Text |
| Country/Region | Country of the order | Text |
| City | City of the order | Text |
| State/Province | State or province of the order | Text |
| Postal Code | Mail code (not used for calculations) | Text |
| Region | Sales area, such as West or East | Text |
| Product ID | Code for a product | Text |
| Category | Broad product group | Text |
| Sub-Category | Narrower product group | Text |
| Product Name | Name of the product | Text |
| Sales | Money value of the row's sale | Decimal |
| Quantity | Number of units | Whole number |
| Discount | Price reduction as a fraction (0.2 = 20%) | Decimal |
| Profit | Money gained on the row; negative means a loss | Decimal |