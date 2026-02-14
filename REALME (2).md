

---
## 📖 Project Title
# 📌 DATA_DIGGER – SQL Database Management Project

This project demonstrates **core SQL operations** such as creating databases, managing tables, inserting records, updating data, deleting rows, applying constraints, performing joins, and using aggregate functions.
It is designed as a **practice-based SQL mini-project** suitable for beginners, students, and anyone learning MySQL.

---

## 📁 **Project Overview**

The **DATA_DIGGER** database consists of four main tables:

1. **Customers**
2. **Orders**
3. **Products**
4. **OrderDetails**

These tables work together to simulate a real-world ordering and purchase system.
The SQL file includes table creation, CRUD operations, aggregate queries, and relational constraints.

---

## 🏗️ **Database Structure**

### **1️⃣ Customers Table**

Stores basic customer information.

| Column      | Type         | Description         |
| ----------- | ------------ | ------------------- |
| CUSTOMER_ID | INT (PK)     | Unique customer ID  |
| NAME        | VARCHAR(50)  | Customer name       |
| EMAIL       | VARCHAR(50)  | Email address       |
| ADDRESS     | VARCHAR(100) | Residential address |

✔ Inserted 5 sample customers
✔ Updated customer addresses
✔ Deleted a customer
✔ Retrieved customers by name

---

### **2️⃣ Orders Table**

Connected to customers using a **foreign key (CustomerID)**.

| Column      | Type          | Description           |
| ----------- | ------------- | --------------------- |
| OrderID     | INT (PK)      | Unique order ID       |
| CustomerID  | INT (FK)      | Refers to CUSTOMER_ID |
| OrderDate   | DATE          | Date of purchase      |
| TotalAmount | DECIMAL(10,2) | Order total           |

✔ Inserted 5 orders
✔ Updated TotalAmount
✔ Deleted an order
✔ Retrieved orders from last 30 days
✔ Applied MAX(), MIN(), AVG()

---

### **3️⃣ Products Table**

| Column       | Type          | Description     |
| ------------ | ------------- | --------------- |
| Product_ID   | INT (PK)      | Product ID      |
| Product_Name | VARCHAR(50)   | Name of product |
| Price        | DECIMAL(10,2) | Product price   |
| Stock        | INT           | Stock quantity  |

✔ Inserted sample products
✔ Updated product prices
✔ Sorted products by price
✔ Used BETWEEN, MAX(), MIN()
✔ Deleted product if stock is zero

---

### **4️⃣ OrderDetails Table**

Maintains relationship between orders and products.

| Column         | Type          | Description        |
| -------------- | ------------- | ------------------ |
| OrderDetail_ID | INT           | Unique detail id   |
| OrderID        | INT (FK)      | Refers to Orders   |
| Product_ID     | INT (FK)      | Refers to Products |
| SubTotal       | DECIMAL(10,2) | Cost for product   |

✔ Inserted sample entries
✔ Retrieved details for each order
✔ SUM() used for total revenue
✔ COUNT() used to find product sale frequency

---

## 🔍 **Key SQL Concepts Covered**

This project covers:

✔ Database creation
✔ Table creation
✔ Primary & Foreign keys
✔ INSERT, UPDATE, DELETE operations
✔ ORDER BY, WHERE, BETWEEN filters
✔ Aggregate functions → SUM(), COUNT(), MAX(), MIN(), AVG()
✔ Real-world table relationships (1-to-many)
✔ Data retrieval using conditions

---

## 📊 **Sample Outputs**

* Customer list
* Orders placed in the last 30 days
* Most expensive and cheapest product
* Total revenue generated
* Number of times a product was sold

---

## 🚀 **How to Use This Project**

1. Install MySQL / MySQL Workbench
2. Copy the SQL script into a new query window
3. Execute the script step-by-step
4. Explore and modify the database based on your learning goals

---

## 📝 **Purpose of This Project**

This SQL project helps beginners understand:

* How database relationships work
* How real business data flows through different tables
* How to write efficient SQL queries
* How to perform data analysis using SQL functions


---

## 👨‍💻 Author
**Kripal K Prajapati**  
Student | MERN & SQL Learner

---

## 🧰 Technologies Used
- MySQL
- MySQL Workbench
- SQL

---

## ▶ How to Run This Project
1. Open MySQL Workbench
2. Create database:
```sql
CREATE DATABASE project_db;
USE project_db;
```
3. Import the `.sql` file
4. Run all queries step by step

---

## 📊 Sample Output

### Show All Customers
```sql
SELECT * FROM Customers;
```

### Total Revenue
```sql
SELECT SUM(SubTotal) FROM OrderDetails;
```

### Top 3 Products
```sql
SELECT ProductID, SUM(Quantity) AS TotalSold 
FROM OrderDetails 
GROUP BY ProductID 
ORDER BY TotalSold DESC 
LIMIT 3;
```

---

## 📌 Conclusion
This project demonstrates basic SQL operations such as table creation, insertion, selection, and aggregation functions.  
It is useful for beginners and mini project submissions.

---

## 👨‍💻 Author

**Kripal K Prajapati**