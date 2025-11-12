
# 🚀 **QuickBite Express — Crisis Recovery Analysis Dashboard**

## **📌 Project Description / Purpose**
In **June 2025**, *QuickBite Express*, a Bengaluru-based food delivery startup, faced a major crisis following viral food safety incidents and operational outages — leading to a **60% drop in orders**, **55% revenue loss**, and declining customer trust.  

This project analyzes **Pre-Crisis, Crisis, and Recovery** performance using **SQL, Excel, and Power BI** to uncover root causes, assess recovery strategies, and recommend data-driven actions for **sustainable business growth and customer trust restoration**.

---

## **🛠 Tech Stack**
- **SQL (MySQL Workbench)** – Data extraction, cleaning, and KPI calculations  
- **Excel** – Data validation, pre-processing, and statistical summaries  
- **Power BI** – Dashboard design and storytelling visualization  
- **DAX** – KPI metrics and time-intelligence modeling  

---

## **📂 Data Source & Model Overview**
- **Database:** `food_insights_db`  
- **Data Period:** Jan–Dec 2025  
- **Fact Tables:**  
  - `fact_orders`  
  - `fact_order_items`  
  - `fact_delivery_performance`  
  - `fact_ratings`  
- **Dimension Tables:**  
  - `dim_customer`  
  - `dim_restaurant`  
  - `dim_menu_item`  
  - `dim_delivery_partner`  
  - `dim_date` (Custom DAX-generated table)  

**Phase Classification (via Date Table):**
- 🟢 **Pre-Crisis:** Jan–May 2025  
- 🔴 **Crisis:** Jun–Sep 2025  
- 🟠 **Recovery:** Oct–Dec 2025  

---

## **✨ Features / Highlights**

### **1️⃣ Business Problem**
QuickBite faced:
- Major **customer churn** due to food safety incidents.  
- **Operational inefficiencies** in delivery SLA and cancellations.  
- Loss of **revenue and brand reputation** in Tier-1 markets.  

### **2️⃣ Project Objectives**
- Track **orders and revenue trends** across pre-crisis, crisis, and recovery phases.  
- Measure **operational KPIs** like SLA delay, delivery time, and cancellation rates.  
- Analyze **customer sentiment** using ratings and reviews.  
- Evaluate **restaurant partner performance** and risk levels.  
- Propose **recovery strategies** for business continuity and trust restoration.  

### **3️⃣ Methodology**
| Step | Process | Tools Used |
|------|----------|------------|
| 1 | Data acquisition from 6 CSV files | SQL Workbench |
| 2 | Data cleaning (nulls, duplicates, timestamps) | SQL, Excel |
| 3 | Data modeling (Fact-Dimension) | Power BI |
| 4 | KPI & metric calculation | SQL, DAX |
| 5 | Dashboard visualization | Power BI |
| 6 | Insights & recommendations | Excel, Power BI |

---

## **📊 Key Findings**

### 🧮 **Order & Revenue Analysis**
| Phase | Orders | Revenue | Change |
|--------|--------|----------|--------|
| Pre-Crisis | 113K | ₹24.5 Cr | — |
| Crisis | 35K | ₹10.8 Cr | ↓ 56% |
| Recovery | 85K | ₹18.6 Cr | +72% from Crisis |

> **Insight:** Orders and revenue dropped sharply during the crisis but rebounded strongly after implementing safety and logistics improvements.

---

### 🌆 **City-Wise Performance**
| City | % Order Decline | Remark |
|------|------------------|---------|
| Bengaluru | 69% | Heavily impacted by outages |
| Mumbai | 68% | Safety incident concerns |
| Delhi | 65% | Trust-related decline |
| Ahmedabad | 50% | Fastest recovery |
| Pune | 52% | Tier-2 stability |

> **Insight:** Tier-1 cities were hardest hit, while Tier-2 cities like Ahmedabad & Pune led recovery.

---

### 🚚 **Delivery SLA & Cancellations**
| Metric | Pre-Crisis | Crisis | Change |
|---------|-------------|--------|--------|
| Avg Delivery Time | 39.5 mins | 60.1 mins | +52% |
| SLA Delay | 2.0 mins | 17.6 mins | ↑ 8× |
| Cancellation Rate | 6% | 12% | Doubled |

> **Insight:** Delivery inefficiency was a key contributor to low satisfaction and order loss.

---

### 🌟 **Customer Ratings & Sentiment**
| Metric | Pre-Crisis | Crisis | Change |
|---------|-------------|--------|--------|
| Avg Rating | 4.3 | 3.4 | ↓ 0.9 |
| Sentiment Score | 0.76 | 0.43 | ↓ 43% |
| Top Negative Keywords | “late”, “cold food”, “refund”, “unhygienic” | |

> **Insight:** Customer sentiment peaked negative in July–Aug 2025, then improved after hygiene campaigns and brand recovery initiatives.

---

### 🍽 **Partner Restaurant Insights**
| Risk Level | % of Restaurants | Key Traits |
|-------------|------------------|-------------|
| High | 15% | Low ratings (<3.5), high cancellations (>10%) |
| Medium | 35% | Moderate SLA delays |
| Low | 50% | Stable, high-performing partners |

> **Insight:** Most at-risk partners are concentrated in Bengaluru & Hyderabad; retraining and hygiene audits are critical.

---

## **📈 KPI Summary**
| KPI | Value | Comment |
|------|--------|----------|
| Total Orders | 150K | Across all phases |
| Revenue Recovery | 72% | Post-crisis improvement |
| Order Recovery | 80% | Within 3 months |
| Avg SLA Delay | 17.6 mins | Needs optimization |
| Avg Rating | 3.9 | Improving trend |
| Positive Sentiment | 0.72 | Strong comeback |
| High-Risk Partners | 15% | Require audit action |

---

## **📊 Dashboard Overview**
**Power BI Pages:**
1. **Orders & Trends** – Crisis dip and recovery patterns.  
2. **City Insights** – City-level slicers and KPIs.  
3. **Delivery Performance** – SLA delay and cancellations.  
4. **Customer Insights** – Loyalty, churn, and engagement metrics.  
5. **Sentiment Insights** – Rating trends and word cloud visuals.  
6. **Restaurant Insights** – Partner risk segmentation.  
7. **Executive Summary** – KPI comparison (Pre vs Crisis vs Recovery).  
8. **Storyboard Page** – “Crisis → Decline → Recovery” visual narrative.  

---

## **💡 Strategic Recommendations**
| Focus Area | Issue | Recommended Action |
|-------------|--------|--------------------|
| Customer Retention | 20% churned post-crisis | Launch loyalty & “We’re Back” campaigns |
| Delivery Operations | SLA delays up 52% | Implement predictive route optimization |
| Restaurant Partnerships | 15% high-risk | Conduct hygiene audits & incentive programs |
| Customer Sentiment | Negative reviews mid-crisis | Continue transparency & rebranding efforts |
| Market Strategy | Tier-2 recovery faster | Increase marketing in emerging cities |

---

## **📂 Deliverables**
| Deliverable | Tool | Description |
|--------------|-------|-------------|
| SQL Scripts | MySQL | Data extraction & transformation |
| Analytical Dashboard | Power BI | 8-page interactive report |
| Insights Report | Word/PDF | Final crisis-recovery summary |
| Presentation | Power BI / PPT | Storyboard for leadership insights |

---

## **🧠 Key Learnings**
- Combined **SQL + Power BI** for advanced crisis analytics and KPI automation.  
- Demonstrated expertise in **data cleaning, modeling, and visualization storytelling**.  
- Applied **time-based segmentation** (Pre, Crisis, Recovery) to reveal trends and patterns.  
- Delivered actionable insights that align with **business recovery strategies**.  

---

## **📁 Folder Structure**
```
QuickBite-Crisis-Recovery/
├─ README.md
├─ data/
│  ├─ orders.csv
│  ├─ delivery.csv
│  ├─ ratings.csv
│  └─ restaurants.csv
├─ sql/
│  ├─ data_cleaning.sql
│  ├─ kpi_analysis.sql
│  ├─ customer_sentiment.sql
│  └─ partner_risk.sql
├─ pbix/
│  └─ QuickBite_Recovery_Dashboard.pbix
├─ docs/
│  ├─ QUICKBITE_Recovery_Report.pdf
│  ├─ summary_notes.docx
│  └─ storyboard.png
└─ assets/
   ├─ dashboard_home.png
   ├─ sentiment_page.png
   └─ recovery_storyboard.png
```

---

## **👨‍💻 Author**
**Durga Prasanth**  
📍 *Data Analyst – Crisis Recovery Project*  
📧 prasanthyd916@gmail.com 
🧰 **Tools Expertise:** SQL • Excel • Power BI  
🗓 **Project Duration:** June 2025 – November 2025  
🔗 [LinkedIn](https://www.linkedin.com/in/durga-prasanth-yesu-824945230/) • [GitHub](https://github.com/prasanth5566/)
