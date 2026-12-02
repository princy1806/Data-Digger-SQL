# Data Digger – SQL E-Commerce Database

A beginner-friendly MySQL project that models a small e-commerce system, covering database design, table relationships, and common SQL operations.

## 📌 Project Description

Data Digger is a relational database project built in MySQL. The `Data_digger` database stores customers, their orders, the products they buy, and the line items of each order. The SQL script creates the tables, inserts sample data, and runs example queries (CRUD, filtering, sorting, and aggregation) on every table. It is designed to practise core SQL skills and to answer simple business questions such as total revenue, best-selling products, and recent orders.

## ✨ Features

- Four related tables: `Customers`, `Orders`, `Products`, `OrderDetails`
- Data integrity using primary keys, foreign keys, `UNIQUE`, `NOT NULL`, and `AUTO_INCREMENT`
- Complete CRUD operations (Create, Read, Update, Delete) on each table
- Filtering with `WHERE` and `BETWEEN`
- Sorting and limiting results with `ORDER BY` and `LIMIT`
- Aggregate functions: `SUM()`, `AVG()`, `MAX()`, `MIN()`, `COUNT()`
- Grouping data with `GROUP BY`
- Date-based queries using `CURDATE()`, `DATE_SUB()`, and `INTERVAL`
- Business insights: total revenue, top 3 most ordered products, orders from the last 30 days

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| MySQL 8.0 | Relational database management system |
| SQL | Querying and managing data |
| MySQL Workbench | Running and testing the script |
| Visual Studio Code | Writing and editing the SQL script |
| Git and GitHub | Version control and hosting |

## 🗄️ Database Schema

| Table | Purpose | Key Columns |
|-------|---------|-------------|
| `Customers` | Customer details | `customer_id` (PK), `customer_name`, `customer_email` (UNIQUE), `customer_address` |
| `Orders` | Orders placed by customers | `order_id` (PK), `customer_id` (FK), `order_date`, `total_amount` |
| `Products` | Product catalog and stock | `product_id` (PK), `product_name`, `product_price`, `product_stock` |
| `OrderDetails` | Products inside each order | `order_detail_id` (PK), `order_id` (FK), `product_id` (FK), `order_quantity`, `subtotal` |

### Relationships

```
Customers (1) ────< Orders (1) ────< OrderDetails >──── (1) Products
```

- One customer can place many orders.
- One order can contain many order details.
- One product can appear in many order details.

## 🔍 Sample Queries

**Orders placed in the last 30 days**
```sql
SELECT * FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
```

**Total revenue from all orders**
```sql
SELECT SUM(subtotal) AS Total_Revenue
FROM OrderDetails;
```

**Top 3 most ordered products**
```sql
SELECT product_id, SUM(order_quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY product_id
ORDER BY TotalQuantity DESC
LIMIT 3;
```

**Products priced between Rs. 500 and Rs. 2000**
```sql
SELECT * FROM Products
WHERE product_price BETWEEN 500 AND 2000;
```

## 🚀 How to Run / Installation

### Prerequisites
- MySQL Server 8.0 or later
- MySQL Workbench, DBeaver, or the MySQL command line
- Visual Studio Code (optional, for editing the SQL script)

### Steps

1. Clone the repository:
   ```bash
   git clone https://github.com/princy1806/Data-Digger-SQL.git
   cd Data-Digger-SQL
   ```
2. Open `Data_digger.sql` in your MySQL client.
3. Run the script from top to bottom. It will create the `Data_digger` database, build all tables, insert the sample data, and execute the queries.

Or run it from the command line:
```bash
mysql -u root -p < Data_digger.sql
```

> **Note:** Run the script on a fresh database. Running it twice will fail because the tables already exist.

## 📁 Project Structure

```
├── Data_digger.sql 
├── output.txt
└── README.md         
```

## 🎯 Key Learnings

- Designing relational tables and linking them with foreign keys
- Keeping data valid using constraints
- Writing queries to answer simple business questions

## 👩‍💻 Author / Developer

**Princy Pansuriya**
