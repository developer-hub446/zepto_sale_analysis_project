# zepto_sale_analysis_project


> A structured SQL analysis of Zepto's product catalogue — covering data cleaning, inventory insights, pricing strategy, and category-level revenue estimation.

---

## 📌 Project Overview

Zepto is a fast-growing Indian quick-commerce platform that delivers groceries in under 10 minutes. This project analyses a snapshot of Zepto's product catalogue to uncover pricing patterns, stock availability, discount strategies, and inventory distribution — answering real business questions a data analyst would face in a retail or e-commerce setting.

---

## 📂 Dataset

| Attribute | Details |
|---|---|
| **Source** | Zepto product catalogue (scraped/public dataset) |
| **File** | `zepto_v2.csv` |
| **Rows** | 3,732 SKUs |
| **Categories** | 14 product categories |

### Columns

| Column | Type | Description |
|---|---|---|
| `sku_id` | SERIAL (PK) | Unique product identifier |
| `category` | VARCHAR | Product category (e.g., Fruits & Vegetables) |
| `name` | VARCHAR | Product name |
| `mrp` | NUMERIC | Maximum Retail Price (in paise → converted to ₹) |
| `discountPercent` | NUMERIC | Discount offered (%) |
| `availableQuantity` | INTEGER | Units available in inventory |
| `discountedSellingPrice` | NUMERIC | Final price after discount |
| `weightInGms` | INTEGER | Product weight in grams |
| `outOfStock` | BOOLEAN | Stock availability flag |
| `quantity` | INTEGER | Pack size / quantity unit |

### Categories Covered
`Beverages` · `Biscuits` · `Chocolates & Candies` · `Cooking Essentials` · `Dairy, Bread & Batter` · `Fruits & Vegetables` · `Health & Hygiene` · `Home & Cleaning` · `Ice Cream & Desserts` · `Meats, Fish & Eggs` · `Munchies` · `Paan Corner` · `Packaged Food` · `Personal Care`

---

## 🛠️ Tools & Technologies

- **Database:** PostgreSQL
- **Language:** SQL
- **IDE:** pgAdmin / DBeaver
- **Data:** CSV import via `COPY` or pgAdmin import wizard

---

## 🧹 Data Cleaning Steps

Before any analysis, the raw data was cleaned to ensure accuracy:

1. **Null Value Check** — Identified and flagged rows with missing values across all columns.
2. **Removed Zero-Price Products** — Deleted records where `mrp = 0`, as these were invalid entries.
3. **Currency Conversion** — Original prices were stored in **paise**; converted to **Rupees (₹)** by dividing by `100.0`.
4. **Duplicate Name Review** — Identified product names appearing with multiple SKUs (expected for variant products like different pack sizes).

---

## 📊 Business Questions Answered

### Q1 — Top 10 Best-Value Products by Discount
> Which products offer the highest discount percentage to customers?

Ranked all distinct products by `discountPercent` descending to surface the best deals on the platform.

---

### Q2 — High-MRP Products That Are Out of Stock
> Which premium products (MRP > ₹200) are currently unavailable?

Filters for `outOfStock = TRUE` and `mrp > 200`, helping the business prioritise restocking for high-value items.

---

### Q3 — Estimated Revenue by Category
> Which categories generate the most potential revenue from current inventory?

Calculated as `discountedSellingPrice × availableQuantity` per category — giving a proxy for revenue if all stock sells.

---

### Q4 — Premium Products with Low Discounts
> Which products priced above ₹500 have less than 10% discount?

Identifies opportunities where pricing strategy could be adjusted to boost conversion on premium SKUs.

---

### Q5 — Top 5 Categories by Average Discount
> Which categories are most aggressively discounted on average?

Ranks categories by `AVG(discountPercent)` — useful for understanding where Zepto competes most on price.

---

### Q6 — Price Per Gram (Value-for-Money Ranking)
> For products above 100g, which offer the best price-per-gram?

`discountedSellingPrice / weightInGms` gives a comparable unit price across products of different sizes.

---

### Q7 — Weight-Based Product Segmentation
> How do products break down into Low / Medium / Bulk weight categories?

Used a `CASE` statement to group SKUs:
- **Low** — under 1,000g
- **Medium** — 1,000g to 4,999g
- **Bulk** — 5,000g and above

---

### Q8 — Total Inventory Weight by Category
> Which categories hold the most physical inventory (in grams)?

`SUM(weightInGms × availableQuantity)` per category — useful for logistics and warehouse planning.

---

## 📈 Key Findings

- **3,279 SKUs in stock** vs **453 out of stock** (~12% stockout rate)
- Several **premium products (MRP > ₹200)** are out of stock, representing lost revenue opportunity
- **Price-per-gram analysis** reveals significant variation across categories — useful for value-tier benchmarking
- Some categories offer **much higher average discounts**, indicating a competitive pricing strategy in those segments
- Currency was originally stored in **paise** — a common data quality issue in Indian e-commerce datasets

---

## 🗂️ Project Structure

```
zepto-sql-analysis/
│
├── zepto_v2.csv                  # Raw dataset
├── zepto_sql_analysis.sql        # All SQL queries (cleaning + analysis)
└── README.md                     # Project documentation
```

---

## 🚀 How to Run

1. **Set up PostgreSQL** (v13+ recommended)
2. **Create the database and table** using the `CREATE TABLE` statement in `zepto_sql_analysis.sql`
3. **Import the CSV:**
   ```sql
   COPY zepto(category, name, mrp, discountPercent, availableQuantity,
              discountedSellingPrice, weightInGms, outOfStock, quantity)
   FROM '/your/path/zepto_v2.csv'
   DELIMITER ','
   CSV HEADER;
   ```
4. **Run the cleaning steps** (remove zero-price rows, convert paise → ₹)
5. **Execute the analysis queries** one by one to explore insights

---

## 🙋 About Me

I'm a data analyst passionate about turning raw data into actionable insights. This project is part of my portfolio demonstrating SQL proficiency in real-world e-commerce scenarios.

📬 Connect with me on [LinkedIn](#) | 🌐 [Portfolio](#) | 📧 [Email](#)

---

## 📄 License

This project is for educational and portfolio purposes. Dataset is publicly available.
