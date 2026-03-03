#  Bookstore Sales Analysis – SQL Project

This project uses a bookstore database to perform  SQL analysis, including data cleaning, integration, and extraction of meaningful patterns. It was created to strengthen SQL skills and understand data-driven decision-making for  businesses.

---

##  Project Overview

- 🔍 **Goal**: Analyze customer behavior, sales performance, author and book trends.
- 📁 **Dataset Tables**:
  - `customers.csv`
  - `orders.csv`
  - `order_items.csv`
  - `books.csv`
  - `authors.csv`

---

##  Step 1: Data Cleaning

- Checked for missing `order_id`, `book_id`, `author_id`
- Removed duplicate customer IDs if any
- Ensured correct joins by checking data types and nulls

---

## 🔗 Step 2: Data Integration

Performed SQL `JOIN`s to combine:
- Orders ↔ Customers
- Orders ↔ Order_Items ↔ Books ↔ Authors

---

## Step 3: Business Insights

###  Sales Analysis
- Monthly revenue trends using `DATE_TRUNC()`
- Best-selling books and authors by total quantity
- Revenue contribution by author

###  Customer Analysis
- Top 5 highest-spending customers
- top-selling author overall

---
## conclusion

"I look forward to building more end-to-end data projects and applying these skills in real business environments."
