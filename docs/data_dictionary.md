# Data Dictionary

The project uses a small star-schema-style warehouse in the `gold` schema.

## `gold.dim_customers`

| Column | Description |
|---|---|
| `customer_key` | Warehouse customer identifier |
| `customer_id` | Source-system customer identifier |
| `customer_number` | Business customer number |
| `first_name`, `last_name` | Customer name |
| `country` | Customer country |
| `marital_status`, `gender` | Customer profile attributes |
| `birthdate` | Customer date of birth |
| `create_date` | Record creation date |

## `gold.dim_products`

| Column | Description |
|---|---|
| `product_key` | Warehouse product identifier |
| `product_id` | Source-system product identifier |
| `product_number` | Business product number |
| `product_name` | Product name |
| `category_id`, `category`, `subcategory` | Product hierarchy |
| `maintenance` | Maintenance classification |
| `cost` | Product cost |
| `product_line` | Product line classification |
| `start_date` | Product start date |

## `gold.fact_sales`

| Column | Description |
|---|---|
| `order_number` | Sales order number |
| `product_key` | Product dimension reference |
| `customer_key` | Customer dimension reference |
| `order_date` | Order date |
| `shipping_date` | Shipping date |
| `due_date` | Due date |
| `sales_amount` | Sales value |
| `quantity` | Units sold |
| `price` | Unit price |

## Relationships

```text
gold.dim_customers  1 ──── *  gold.fact_sales  * ──── 1  gold.dim_products
	   customer_key                 customer_key / product_key
```
