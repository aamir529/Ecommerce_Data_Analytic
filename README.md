# E-Commerce Sales Data Analytics

An end-to-end E-Commerce Data Analytics project covering **automated data cleaning**, **feature engineering**, **Exploratory Data Analysis (EDA)**, and **MySQL relational reporting & RFM customer segmentation** across 50,000 Indian e-commerce transactions (January 2024 – August 2026).

---

## Project Structure

```text
Ecommerce_Data_Analytic/
├── data/
│   ├── ecommerce_sales_raw_50000.csv    # Raw transaction export (50,000 rows, 16 columns)
│   └── ecommerce_sales_raw_50000.xlsx   # Raw Excel workbook (sheet: Raw_Data)
├── python/
│   ├── data_cleaning.ipynb              # Initial notebook draft
│   └── EDA.ipynb                        # Initial EDA placeholder
├── data_cleaning.ipynb                  # Full 76-cell Python cleaning & feature engineering pipeline
├── EDA.ipynb                            # Full 56-cell exploratory analysis & visualization notebook
├── MYSQL.sql                            # MySQL schema DDL, bulk CSV load, KPI queries & RFM query
├── ecommerce_sales_cleaned.csv          # Cleaned dataset (49,625 rows, 27 columns incl. Sales & Discount_Band)
└── ecommerce_sales_cleaned.xlsx         # Cleaned Excel export (49,625 rows, 25 columns)
```

---

## Tech Stack

- **Python:** Pandas, NumPy, Matplotlib, Seaborn, OpenPyXL
- **Notebooks:** Jupyter Notebook / JupyterLab
- **Database:** MySQL (`LOAD DATA LOCAL INFILE`, aggregations, `DATEDIFF` / `STR_TO_DATE` RFM segmentation)

---

## Data Cleaning Pipeline (`data_cleaning.ipynb`)

1. **Missing Value Handling:** Filled missing `Customer_ID` (298), `Product` (201), and `Payment_Method` (253) with `"unknown"`; imputed missing `Discount` (400), `Delivery_Days` (299), and `Customer_Rating` (599) using column medians.
2. **Deduplication & Standardization:** Removed `150` exact duplicate rows (`50,000 -> 49,850`), stripped whitespace across text fields, and applied `.str.title()` to `Category` and `City`.
3. **Date & Domain Filtering:** Dropped `120` invalid `Order_Date` rows (`NaT`), `35` rows with `Quantity <= 0`, `35` rows with `Selling_Price <= 0`, and `35` rows with `Delivery_Days < 0`, retaining **49,625 validated records** (99.25% retention).
4. **Feature Engineering:** Added `Revenue`, `Calculated_revenue`, `Calculated_Profit`, `Profit_difference`, `Profit_Margin`, `Year`, `Month`, `Month_Name`, and `Year_month`.

---

## Key EDA & Business Findings (`EDA.ipynb`)

| Metric | Value |
| :--- | :--- |
| **Total Validated Orders** | 49,625 (99,367 total units) |
| **Unique Customer IDs** | 11,819 (11,818 known + `unknown`) |
| **Total Sales Revenue** | ₹1,038,545,205.06 (₹1,038.55M) |
| **Total Net Profit** | ₹80,487,404.75 (₹80.49M) |
| **Average Order Value (AOV)** | ₹20,927.86 |
| **Average Delivery Lead Time** | 4.86 days |
| **Average Customer Rating** | 3.81 / 5.00 |
| **Overall Return Rate** | 9.79% (4,860 returned orders) |

- **Top Category:** **Electronics** leads with ₹360.94M in sales and ₹34.55M in profit, followed by **Home & Kitchen** (₹215.23M sales) and **Fashion** (₹197.97M sales).
- **Discount Impact:** Average order profit drops from **₹2,522.94** at `0%` discount (47.50% avg margin) to **₹7.59** at `30%` discount.
- **Payment Mix:** **UPI** leads order volume with 15,357 orders (30.95%, ₹336.71M sales), followed by Credit Card (10,983 orders).
- **Top States:** Maharashtra (₹127.99M) and Karnataka (₹114.07M) lead regional sales.

---

## MySQL Analytics & RFM Segmentation (`MYSQL.sql`)

`MYSQL.sql` sets up the `ecommerce_analytics` database and `orders` table, loads `data/ecommerce_sales_raw_50000.csv`, computes category/product/state/payment/return KPIs, and runs a customer **RFM (Recency, Frequency, Monetary)** query across customer accounts.

---

## Author

- **MD Aamir Alam** (`aamir529`)
