# 📊 D2C E-Commerce Growth Quality Analysis

**SQL + Power BI case study evaluating whether e-commerce growth is healthy, sustainable, and retention-led.**

---

## 🔎 Business Question

Is revenue growth translating into stronger customer economics — or is the business increasingly dependent on one-time purchases and concentrated revenue sources?

The analysis evaluates:

- customer purchase structure
- revenue concentration
- category-level one-time vs repeat revenue
- revenue trends over time
- geographic revenue concentration
- relative freight charges as an operational indicator

---

## 🗂 Dataset

**Source:** Brazilian E-Commerce Public Dataset by Olist

The dataset contains transactional information across orders, order items, customers, products, sellers, payments, reviews, and geolocation.

The analysis primarily uses:

| Table | Purpose |
|---|---|
| `orders` | Order status and timestamps |
| `order_items` | Item-level price and freight values |
| `customers` | Customer-level aggregation and city-level analysis |
| `products` | Product/category analysis |


Only delivered orders are included in the core revenue analysis. Revenue is measured using item prices (excluding freight), and all monetary values are reported in Brazilian reais (BRL).

---

## 🛠 Analytical Approach

### SQL — Analytical Layer

PostgreSQL was used to perform the underlying analysis, including:

- multi-table joins
- CTE-based query structuring
- customer segmentation and customer distribution analysis
- revenue concentration analysis
- category-level revenue analysis
- time-series analysis
- city-level efficiency analysis
- relative freight charge analysis
- window functions for ranking and cumulative revenue

### Power BI — Visualization Layer

The SQL outputs were then used to build a two-page executive dashboard focused on business storytelling rather than chart volume.

The dashboard communicates:

1. **Growth quality** — revenue trend, order volume, overall AOV, and customer share versus revenue share
2. **Structural drivers** — customer revenue concentration, category dependency, and geographic concentration
3. **Business implications** — concise findings and recommended actions

---

# 📊 Power BI Dashboard

## Page 1 — D2C E-Commerce Growth Quality

The executive overview evaluates whether revenue growth is translating into stronger customer economics.

**Key views:**
- Monthly revenue trend
- Customer share vs. merchandise revenue share
- Top categories by revenue and repeat mix
- Total revenue, delivered orders, overall AOV, and repeat customer share KPIs

![D2C E-Commerce Growth Quality Dashboard](dashboard/D2C-Ecommerce-Growth-Quality.png)

## Page 2 — Customer & Operational Drivers

The second page focuses on structural concentration and the business implications of the observed growth pattern.

**Key views:**
- Revenue concentration curve
- One-time vs repeat revenue mix by category
- Revenue concentration across top cities
- Business implications and recommended actions

![Customer & Operational Drivers Dashboard](dashboard/Customer-Operational-Drivers.png)

**Editable Power BI file:** [`D2C-Ecommerce-Growth-Quality.pbix`](dashboard/D2C-Ecommerce-Growth-Quality.pbix)

---

# 📌 Key Findings

### 1. Revenue is concentrated among higher-value customers

The top 10% and top 20% of customers contribute approximately 41% and 57% of merchandise revenue, respectively, indicating uneven revenue distribution across the customer base.

### 2. One-time buyers dominate revenue

Among 93,358 unique buyers with delivered orders, 2,801 (3.0%) placed more than one order during the observed period; the remaining 90,557 (97.0%) placed one order each. Repeat buyers accounted for approximately 5.5% of merchandise revenue, compared with 94.5% from one-time buyers. Although total revenue per repeat buyer was approximately 1.9 times that per one-time buyer, this comparison includes the effect of repeat buyers placing more orders by definition; it does not demonstrate higher spending per order or greater profitability. The low observed repeat-purchase share warrants investigating potential second-purchase opportunities, accounting for differences in customers' time available to return. One-time buyers also account for most revenue across the highest-revenue categories.

### 3. Revenue is geographically concentrated

São Paulo generates approximately **R$1.86M**, nearly twice Rio de Janeiro at approximately **R$0.96M**.

---

# 💡 Business Recommendations

- Investigate product categories and first-time buyer segments with plausible second-purchase opportunities. Randomly assign eligible first-time buyers to a targeted second-purchase offer or a no-offer control group, then compare their 90-day repeat-purchase rates and revenue per customer. Evaluate incremental revenue alongside discount and campaign costs before deciding whether to launch more broadly. The 90-day window is a proposed experiment design, not a retention result already measured in this dataset.
- Use category-level repeat revenue performance to identify stronger retention opportunities.
- Concentrate expansion efforts on proven high-revenue markets before broad geographic scaling, subject to further demand and cost validation.

---

## ⚠ Limitations

- No product cost or complete operating-cost data is available, so true profit/margin cannot be calculated.
- No marketing or customer acquisition cost data is available.
- Customer demographics are not available.
- Repeat customer share measures observed multiple purchases within the dataset window, not a fixed-period retention rate. Customers have unequal follow-up time.
- Freight values represent recorded freight charges, not verified logistics costs. Freight-to-revenue ratios may be unstable in low-volume cities and cannot establish profitability.
- The Olist dataset represents Brazilian e-commerce and is used as the source context for this D2C case study.

---

## 📂 Repository Structure

```text
📁 sql/
   ├── 01_customer_segmentation.sql
   ├── 01b_customer_distribution.sql
   ├── 02_revenue_concentration.sql
   ├── 03_category_analysis.sql
   ├── 04_city_analysis.sql
   ├── 05_time_trend_analysis.sql
   └── 06_freight_efficiency_analysis.sql

📁 dashboard/
   ├── D2C-Ecommerce-Growth-Quality.pbix
   ├── D2C-Ecommerce-Growth-Quality.png
   └── Customer-Operational-Drivers.png

README.md
```

---

## 💡 Skills Demonstrated

- PostgreSQL
- Multi-table joins
- CTEs
- Window functions
- Customer segmentation and distribution analysis
- Revenue concentration analysis
- Category analysis
- Time-series analysis
- Geographic analysis
- Power BI dashboard development
- Business storytelling and recommendations

---

*👤 Aashka Tanvi — D2C E-Commerce Growth Quality Analysis*
