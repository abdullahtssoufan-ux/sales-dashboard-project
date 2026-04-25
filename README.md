# 📊 Sales Dashboard Project

An end-to-end data project built with **MySQL** and **Power BI**, covering the full pipeline from raw transactional data to an interactive sales dashboard.

---

## 🖼️ Dashboard Preview

<img width="1164" height="661" alt="image" src="https://github.com/user-attachments/assets/7287367a-041e-4f36-a3e1-d2b8a78bcb9f" />




---

## 📌 Project Overview

This project simulates a real-world sales analytics workflow:

- Raw order data is ingested and contains **duplicates** (real-world scenario)
- SQL is used to **clean, deduplicate, and join** the data into analysis-ready views
- Power BI connects to the views and visualizes key business metrics

**Key analyses performed:**
- 📍 Sales performance by region (North, South, East, West)
- 🛍️ Average gross sale by product and category (Tech, Home, Sport)
- 🏆 Best and worst performing products
- 🛒 Online vs in-store channel comparison
- 🧹 Data cleaning: deduplication via `ROW_NUMBER()` window function

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| MySQL | 8.0 | Database, views, data cleaning |
| Power BI Desktop | Latest | Dashboard and visualization |

---

## 🗂️ Project Structure
