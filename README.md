# Email Campaign & User Engagement Analysis

## 💡 Key Business Insights
* **Geographic Concentration:** The analysis reveals that user acquisition and email engagement are heavily concentrated in a few core regions. Targeting marketing automation and localization strategies toward the **Top 10 countries** yields the highest return on investment.
* **Funnel Efficiency (Sent vs. Open vs. Visit):** By combining `account_session` events with email interaction logs (`email_sent`, `email_open`, `email_visit`), stakeholders can track the exact drop-off rates across the user journey—from receiving a campaign to visiting the platform.
* **Subscription & Verification Impact:** Segmenting engagement by account verification status (`is_verified`) and subscription preferences (`is_unsubscribed`, `send_interval`) highlights which audience segments actively interact with campaigns and which require re-engagement campaigns.

---

## 📌 Project Overview
This project analyzes user accounts and their interaction with email campaigns across different countries. The primary objective is to identify the top 10 countries based on the total number of registered accounts and the volume of sent promotional emails. This analysis provides actionable insights to help optimize marketing efforts and target the most engaged regions.

## 🎯 Business Objectives
* Aggregate user account data and email campaign metrics (sent, opened, visited).
* Rank countries based on their total user base and the total number of messages sent.
* Identify the **Top 10 Countries** for targeted marketing efforts and localization strategies.

## 🛠️ Tools & Technologies
* **Google BigQuery (SQL):** Data extraction, transformation, and aggregation.
* **Looker Studio:** Data visualization and dashboarding.
* **SQL Techniques Used:** 
  * Common Table Expressions (CTEs)
  * Window Functions (`SUM() OVER`, `DENSE_RANK()`)
  * `UNION ALL` for combining disparate data streams
  * Complex `JOIN` operations
  * Date/Time manipulations (`DATE_ADD`)

## 🗂️ Data Architecture
The analysis relies on a relational database structure (BigQuery `data-analytics-mate.DA` dataset) containing the following key tables:
* `account`: User demographic and subscription data (`send_interval`, `is_verified`, `is_unsubscribed`).
* `session` & `session_params`: User session details including geographic data (country of origin).
* `email_sent`, `email_open`, `email_visit`: Event tables logging the email lifecycle (funnel).

## 📊 Dashboard & Visualizations
> **Note:** The interactive visualization was built in Looker Studio.

![Looker Dashboard Preview](dashboard/dashboard.png)

## 🚀 How to Run the Code
1. The SQL query is optimized for Google BigQuery.
2. Navigate to the `sql/` folder and open `email_engagement_analysis.sql`.
3. Execute the script within your BigQuery Console (requires access to the project dataset).
