# Customer Shopping Behavior Analysis

End-to-end data analytics project: **Python → MySQL → Power BI**, uncovering what drives customer purchasing decisions, loyalty, and spending in a retail business.

---

## 📌 Table of Contents

1. [Business Problem](#-business-problem)
2. [Dataset](#-dataset)
3. [Project Workflow](#-project-workflow)
4. [Key Insights](#-key-insights)
5. [Dashboard](#-dashboard)
6. [Business Recommendations](#-business-recommendations)
7. [Repository Structure](#-repository-structure)
---

## 🎯 Business Problem

A leading retail company wants to better understand its customers' shopping behavior in order to improve **sales, customer satisfaction, and long-term loyalty**. Management has noticed changes in purchasing patterns across demographics, product categories, and sales channels (online vs. offline), and wants to know which factors — such as **discounts, reviews, seasons, or payment preferences** — drive consumer decisions and repeat purchases.

**Overarching question:**

> *"How can the company leverage consumer shopping data to identify trends, improve customer engagement, and optimize marketing and product strategies?"*

### Deliverables

| # | Deliverable | Tool |
|---|-------------|------|
| 1 | Data preparation & modeling: clean and transform the raw dataset | Python |
| 2 | Data analysis: structure the data, simulate business transactions, extract insights on segments, loyalty, and purchase drivers | SQL (MySQL) |
| 3 | Interactive dashboard highlighting key patterns and trends | Power BI |
| 4 | Project report & presentation with findings and recommendations | PDF / Slides |
| 5 | Well-structured GitHub repository | GitHub |

---

## 📊 Dataset

- **Rows:** 3,900 purchase transactions
- **Columns:** 18
- **Missing data:** 37 values in `Review Rating`

| Group | Features |
|-------|----------|
| Customer demographics | Age, Gender, Location, Subscription Status |
| Purchase details | Item Purchased, Category, Purchase Amount (USD), Season, Size, Color |
| Shopping behavior | Discount Applied, Promo Code Used, Previous Purchases, Frequency of Purchases, Review Rating, Shipping Type, Payment Method |

---

## ⚙️ Project Workflow

### 1. Data Preparation & Cleaning — Python
- Loaded the dataset with `pandas`; explored structure with `df.info()` and `.describe()`.
- **Missing values:** imputed `Review Rating` using the **median rating of each product category**.
- **Column standardization:** renamed all columns to `snake_case`.
- **Feature engineering:**
  - `age_group` — binned customer ages into groups (Young Adult, Adult, Middle-aged, Senior).
  - `purchase_frequency_days` — numeric version of purchase frequency.
- **Consistency check:** `discount_applied` and `promo_code_used` were redundant → dropped `promo_code_used`.
- **Database integration:** export cleaned dataset to csv format, then load it to MySQL Workbench.

### 2. Business Analysis — SQL (MySQL)

Nine business questions were answered with SQL:

1. **Revenue by Gender** — male vs. female revenue
2. **High-Spending Discount Users** — customers who used a discount but still spent above the average purchase amount
3. **Top 5 Products by Rating** — highest average review ratings
4. **Shipping Type Comparison** — average spend, Standard vs. Express
5. **Subscribers vs. Non-Subscribers** — average spend and total revenue
6. **Discount-Dependent Products** — 5 products with the highest share of discounted purchases
7. **Customer Segmentation** — New / Returning / Loyal based on purchase history
8. **Repeat Buyers & Subscriptions** — are customers with more than 5 purchases more likely to subscribe?
9. **Revenue by Age Group** — revenue contribution of each age group

### 3. Visualization — Power BI
An interactive dashboard with filters for subscription status, gender, category, and shipping type.

---

## 🔍 Key Insights

| Area | Finding |
|------|---------|
| **Gender** | Male customers generate about **2× the revenue** of female customers ($157,890 vs. $75,191). |
| **Subscription** | Only **27%** of customers are subscribers (1,053 of 3,900). Average spend is nearly identical between subscribers ($59.49) and non-subscribers ($59.87), so subscription does not currently translate into higher spend. |
| **Loyalty** | **3,116** customers are "Loyal", 701 "Returning", and only 83 "New" — the customer base is dominated by repeat buyers. |
| **Repeat buyers** | Most repeat buyers (2,518) are **not** subscribed vs. 958 who are — a large untapped subscription opportunity. |
| **Shipping** | Express shipping users spend slightly more ($60.48) than Standard ($58.46). |
| **Top-rated products** | Gloves (3.86), Sandals (3.84), Boots (3.82), Hat (3.80), Skirt (3.78). |
| **Discount-dependent products** | Hat (50.00%), Sneakers (49.66%), Coat (49.07%), Sweater (48.17%), Pants (47.37%). |
| **Best sellers** | Jewelry (Accessories), Blouse / Pants (Clothing), Sandals (Footwear), Jacket (Outerwear). |
| **Age groups** | Young Adults contribute the most revenue ($62,143), followed by Middle-aged ($59,197), Adult ($55,978), and Senior ($55,763) — the spread is fairly narrow. |
| **Overall KPIs** | ~3.9K customers · $59.76 average purchase amount · 3.75 average review rating. |

> 💡 Clothing and Accessories lead both revenue and sales volume, while Footwear and Outerwear trail behind.

---

## 📈 Dashboard

The Power BI Customer Behavior Dashboard gives stakeholders a one-page view of customer behavior, with slicers to drill into any segment.

![Dashboard](customer_behavior_analysis/Dashboard.jpg)

---

## 💡 Business Recommendations

1. **Boost subscriptions** — promote exclusive subscriber benefits (free shipping, early access, member pricing); many repeat buyers are not yet subscribed.
2. **Strengthen loyalty programs** — reward repeat buyers and guide "Returning" customers into the "Loyal" segment.
3. **Review discount policy** — products like Hat, Sneakers, and Coat rely heavily on discounts; balance sales boosts with margin control.
4. **Improve product positioning** — highlight top-rated and best-selling products in marketing campaigns.
5. **Targeted marketing** — focus on high-revenue age groups (Young Adult, Middle-aged) and express-shipping users.

---

## 📁 Repository Structure

```
customer-shopping-behavior-analysis/
│
├── customer_shopping_behavior.csv            # Raw dataset
├── customer_shopping_behavior_cleaned.csv    # Cleaned dataset (output of the Python notebook)
├── CustomerBehaviorAnalysis.ipynb            # Data cleaning, feature engineering, load to MySQL
├── customer_behavior_sqlquerries.sql         # 10 business analysis queries (MySQL)
├── customer_shopping_behavior.pbix           # Power BI dashboard
├── Dashboard.jpg                             # Dashboard image
└── README.md
```
