# 🏨 Hotel Booking Analytics & Cancellation Insights System

## 📌 Project Overview

This project analyzes hotel booking data to understand customer behavior and identify the key factors leading to booking cancellations.

The objective is to generate actionable insights that help hotels reduce cancellations and maximize revenue.

---

## 🧠 Business Problem

Why are customers canceling hotel bookings, and how can hotels reduce cancellations to increase revenue?

---

## ⚙️ Tech Stack

* Python (Pandas, NumPy)
* SQL (PostgreSQL)
* Jupyter Lab
* Git & GitHub

---

## 📂 Project Structure

```
hotel-booking-analytics/
│
├── data/
│   ├── hotel_bookings.csv
│   └── cleaned_hotel_bookings.csv
│
├── notebooks/
│   └── data_cleaning.ipynb
│
├── sql/
│   └── analysis_queries.sql
│
├── database/
│   └── postgres_setup.md
│
├── README.md
```

---

## 🧹 Data Cleaning Steps

* Handled missing values (children, agent, country)
* Removed unnecessary columns (company)
* Converted data types
* Created a proper datetime column (arrival_date)
* Removed duplicate records
* Handled outliers in ADR (Average Daily Rate)

---

## 🧮 SQL Analysis

Performed business-driven SQL queries:

* Cancellation rate by hotel type
* Monthly booking trends
* Revenue by customer segment
* Lead time vs cancellation analysis
* Customer behavior analysis

---

## 📊 Key Insights

* City hotels have higher cancellation rates compared to resort hotels
* Longer lead times are strongly associated with higher cancellations
* Transient customers generate the highest revenue
* Booking demand shows clear seasonal trends
* Repeat guests tend to cancel less frequently

---

## 💼 Business Impact

* Helps hotels predict high-risk bookings
* Enables better pricing and cancellation policies
* Improves customer targeting strategies
* Supports revenue optimization decisions

---

## 🚀 How to Run

1. Clone the repository
2. Setup conda environment
3. Run Jupyter notebook for data cleaning
4. Load cleaned data into PostgreSQL
5. Execute SQL queries

---

## 📎 Dataset

[Hotel Booking Demand Dataset](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

---

## 👨‍💻 Author

Sahil Lad
MSc Data Science Student
