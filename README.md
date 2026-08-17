# Flipkart Logistics Optimization — SQL Analytics

## 📌 Project Overview

This project is a **SQL-driven logistics analytics project** focused on analyzing delivery delays, route efficiency, warehouse performance, delivery-agent performance, shipment tracking, and operational KPIs for **Flipkart / Ekart Logistics**.

The objective is to use relational data and SQL analysis to identify logistics inefficiencies, understand the root causes of delivery delays, evaluate operational performance, and provide data-driven recommendations for improving shipment efficiency.

---

## 🎯 Business Objectives

The project focuses on:

- Identifying delivery delays and their patterns
- Finding inefficient delivery routes
- Evaluating warehouse performance and bottlenecks
- Measuring delivery-agent performance
- Analyzing shipment checkpoints and delay reasons
- Calculating important delivery KPIs
- Identifying areas where route planning and operational efficiency can be improved

---

## 🛠️ Tools & SQL Concepts Used

**Database / SQL**

- MySQL
- Data Cleaning
- `SELECT`
- `WHERE`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `LIMIT`
- `JOIN`
- `CASE`
- Aggregate Functions
- Date Functions
- `DATEDIFF()`
- `DATE_FORMAT()`
- Window Functions
- `RANK()`
- `DENSE_RANK()`
- CTEs
- Subqueries

The project requirements specifically include window functions for warehouse-level ranking, CTEs for identifying warehouse bottlenecks, and subqueries for comparing top and bottom delivery agents.

---

## 🗃️ Database Structure

The project works with five main tables:

| Table | Purpose |
|---|---|
| `Orders` | Order-level delivery information, dates, warehouse, route, agent and order details |
| `Routes` | Route distance, locations, travel time and traffic-delay information |
| `Warehouses` | Warehouse information and processing-time metrics |
| `DeliveryAgents` | Agent performance, speed and delivery-efficiency information |
| `ShipmentTracking` | Shipment checkpoints, checkpoint times and delay reasons |

These tables are defined in the project problem statement for analyzing delivery performance, route efficiency, warehouse operations, agent productivity and shipment performance.

---

# 📊 Project Analysis

## 1️⃣ Data Cleaning & Preparation

The first stage focused on preparing the logistics data for analysis.

### Tasks performed

- Identified duplicate `Order_ID` records
- Handled missing traffic-delay values
- Converted date values into `YYYY-MM-DD` format
- Flagged records where `Actual_Delivery_Date` occurred before `Order_Date`

These cleaning requirements are part of Task 1 of the project.

### SQL concepts demonstrated

- `GROUP BY`
- `HAVING`
- `UPDATE`
- `DATE_FORMAT()`
- `CASE`
- Conditional logic

---

## 2️⃣ Delivery Delay Analysis

Delivery delay was calculated by comparing actual delivery dates with expected delivery dates.

### Analysis performed

- Calculated delivery delay in days
- Identified the **Top 10 delayed routes**
- Ranked orders by delivery delay within each warehouse using a window function

The project specifically requires ranking orders within each warehouse based on delay.

### SQL concepts demonstrated

- `DATEDIFF()`
- `AVG()`
- `GROUP BY`
- `ORDER BY`
- `LIMIT`
- `RANK() OVER()`
- `PARTITION BY`

---

## 3️⃣ Route Optimization Analysis

Route-level analysis was performed to identify inefficient delivery routes.

### Metrics calculated

- Average delivery time
- Average traffic delay
- Distance-to-time efficiency ratio

### Additional analysis

- Identified the **3 routes with the worst efficiency ratio**
- Found routes where more than **20% of shipments were delayed**
- Identified potential routes requiring optimization

These are the core requirements of the route optimization task.

### Key SQL concepts

- Aggregation
- Calculated ratios
- `CASE`
- `HAVING`
- Sorting and ranking

---

## 4️⃣ Warehouse Performance Analysis

Warehouse performance was analyzed to identify operational bottlenecks.

### Analysis performed

- Top 3 warehouses by average processing time
- Total shipments vs. delayed shipments
- Bottleneck warehouses where processing time exceeds the global average
- Warehouse ranking based on on-time delivery percentage

The project specifically requires CTE-based identification of warehouses whose processing time is above the global average.

### SQL concepts demonstrated

- CTEs
- `AVG()`
- `CASE`
- `DENSE_RANK()`
- Window functions
- Aggregation

---

## 5️⃣ Delivery Agent Performance

Delivery-agent performance was evaluated using delivery efficiency and average speed.

### Analysis performed

- Ranked agents by on-time delivery percentage within each route
- Identified agents with on-time delivery below **80%**
- Compared the average speed of the top 5 and bottom 5 agents
- Identified opportunities for training and workload balancing

These analyses are defined in Task 5 of the project.

### SQL concepts demonstrated

- `DENSE_RANK()`
- `PARTITION BY`
- Filtering
- Subqueries
- Nested aggregation
- `LIMIT`

---

## 6️⃣ Shipment Tracking Analytics

Shipment tracking data was analyzed to understand checkpoint-level delays.

### Analysis performed

- Identified the last checkpoint and checkpoint time for each order
- Found the most common delay reasons
- Identified orders with more than 2 delayed checkpoints

These requirements are specified in Task 6.

### SQL concepts demonstrated

- Subqueries
- `MAX()`
- `GROUP BY`
- `HAVING`
- Filtering
- Tuple comparison

---

## 7️⃣ Advanced KPI Reporting

The final analysis focused on important logistics KPIs.

### KPIs calculated

**Average Delivery Delay by Region**

Measured average delivery delay using the route's starting location.

**On-Time Delivery Percentage**

`On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) × 100`

**Average Traffic Delay by Route**

Measured average traffic delay for each route.

These KPIs are part of the project's Advanced KPI Reporting task.

---

# 💡 Business Insights & Recommendations

Based on the analysis framework, the project can help logistics teams:

### 1. Optimize inefficient routes

Routes with poor distance-to-time efficiency and high delay percentages should be prioritized for route optimization.

### 2. Address warehouse bottlenecks

Warehouses performing above the global average processing time should be investigated for capacity, processing and operational issues.

### 3. Improve delivery-agent performance

Agents with low on-time delivery percentages can be supported through targeted training and workload balancing.

### 4. Monitor shipment delay reasons

Frequent checkpoint delay reasons can help identify recurring operational problems and improve shipment tracking.

### 5. Track regional delivery KPIs

Monitoring average delivery delay and on-time delivery percentage by region can help management identify areas requiring operational improvement.

---

# 📁 Repository Structure

```text
flipkart-logistics-optimization-sql/
│
├── README.md
├── Task-1.sql
├── Task-2.sql
├── Task-3.sql
├── Task-4.sql
├── Task-5.sql
├── Task-6.sql
├── Task-7.sql
├── SQL_Project_Presentation.pptx
└── SQL_Project_Report.pdf
```

> The repository does not include the original dataset. The SQL scripts contain the analysis queries used for the project.

---

# 📚 SQL Tasks Covered

| Task | Analysis |
|---|---|
| Task 1 | Data Cleaning & Preparation |
| Task 2 | Delivery Delay Analysis |
| Task 3 | Route Optimization Insights |
| Task 4 | Warehouse Performance |
| Task 5 | Delivery Agent Performance |
| Task 6 | Shipment Tracking Analytics |
| Task 7 | Advanced KPI Reporting |

The original project also required a presentation containing the queries and corresponding results for Tasks 1–7.

---

## 📌 Conclusion

This project demonstrates how **SQL can be used to solve practical logistics and delivery-optimization problems**.

Through data cleaning, aggregation, joins, CTEs, subqueries and window functions, the analysis covers the complete logistics workflow—from individual orders and shipment checkpoints to routes, warehouses, delivery agents and business-level KPIs.

The project provides a strong practical demonstration of **SQL, analytical thinking, data interpretation and business problem solving**.

---

## 👤 Author

**Umesh Rajput**

Data Analytics | SQL | Power BI | Excel | Python
