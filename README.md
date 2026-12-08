# 🛒 UAE E-Commerce Checkout Funnel & Cart Abandonment Audit

An end-to-end **Business & Data Analytics** case study investigating checkout funnel friction, payment gateway drop-offs, and revenue leakage across **5,000 e-commerce sessions** in the United Arab Emirates. Using **Python**, **SQL**, and **Power BI**, this audit isolates the root causes behind **AED 614.60K in unrealized Gross Merchandise Value (Lost GMV)** and outlines prioritized UX, payment, and pricing interventions.

---

## 📊 Executive Summary & Key Metrics

| Metric | Value | Business Context |
| :--- | :--- | :--- |
| **Total Checkout Sessions** | **5,000** | Multi-emirate traffic across Dubai, Abu Dhabi, Sharjah & Northern Emirates |
| **Completed Orders** | **2,965** | **59.30%** end-to-end checkout conversion rate |
| **Abandonment Rate** | **40.70%** | **2,035** high-intent carts abandoned before payment completion |
| **Realized GMV** | **AED 1.03M** | Successfully captured order revenue |
| **Lost GMV (Leakage)** | **AED 614,602** | Unrealized revenue lost across checkout friction points |

---

## 📈 Power BI Executive Dashboard

![UAE E-Commerce Checkout Funnel Dashboard](images/Ecommerce-1.png)

### Dashboard Architecture & DAX Logic
* **Cumulative Funnel Progression (`Funnel Sessions`):** Calculates true stage-by-stage reach (`Cart Viewed: 5,000` $\rightarrow$ `Shipping Info: 4,084` $\rightarrow$ `Payment Page: 3,791` $\rightarrow$ `Order Completed: 2,965`), exposing the steepest drop-off (**826 abandoned carts**) between the Payment Page and Order Confirmation.
* **Interactive Slicers:** Dynamic filtering across **City**, **Payment Method**, **Customer Type** (`New`, `Returning`, `VIP`), and **Device** (`Mobile Web`, `Mobile App`, `Desktop`).

### Deep-Dive Visual Breakdown

| Checkout Funnel Progression | Abandonment Revenue Leakage |
| :---: | :---: |
| ![Funnel Chart](images/funnel_chart.png) | ![Abandon Reasons](images/abandon_reasons.png) |

| Device & Segment Friction | Payment Gateway Leakage |
| :---: | :---: |
| ![Device & Segment](images/device_segment_chart.png) | ![Payment Friction](images/payment_friction_table.png) |

---

## 🔍 Exploratory Data Analysis (Python Visual Audit)

![Python Exploratory Visual Audit](images/ecommerce_eda_visuals.png)

### 1. Revenue Leakage by Abandonment Root Cause
* **Forced Account Registration — AED 167.40K Lost GMV:** The #1 source of leakage, blocking first-time shoppers from completing a fast guest checkout.
* **Payment Gateway Timeout / UX Lag — AED 148.98K Lost GMV:** Latency and page timeouts during 3D-Secure verification and BNPL redirects cause high-value carts to fail mid-transaction.
* **Invalid / Missing Promo Code — AED 132.98K Lost GMV:** Prominent empty coupon fields trigger external coupon-hunting exits.
* **Card Declined / OTP Failure — AED 125.38K Lost GMV:** Failed bank SMS OTP deliveries without instant payment fallback result in permanent drop-off.
* **Unexpected Shipping / COD Fees — AED 39.86K Lost GMV:** Late-stage fee shocks on carts priced just below the **AED 200** free-shipping threshold.

### 2. Device & Customer Segment Vulnerability

| Device | New Customer Abandonment | Returning Customer Abandonment | VIP Customer Abandonment |
| :--- | :---: | :---: | :---: |
| **Mobile Web** | **65.55%** | **53.04%** | **50.97%** |
| **Desktop** | **43.89%** | **26.42%** | **26.72%** |
| **Mobile App** | **39.45%** | **26.52%** | **27.65%** |

* **Mobile Web Friction:** New shoppers on **Mobile Web** abandon at **65.55%**—nearly **22 percentage points higher** than Desktop New users (**43.89%**) and **26 percentage points higher** than Mobile App New users (**39.45%**).

### 3. Payment Gateway Friction & Extra Fee Sensitivity

| Payment Method | Total Sessions | Abandonment Rate % | Avg Extra Fees (AED) | Lost GMV (AED) |
| :--- | :---: | :---: | :---: | :---: |
| **Cash on Delivery (COD)** | 932 | **54.94%** | AED 17.08 | AED 155,374.01 |
| **Credit / Debit Card** | 1,699 | **40.91%** | AED 6.28 | AED 205,475.61 |
| **Tabby / Tamara BNPL** | 1,139 | **40.30%** | AED 6.40 | AED 144,487.58 |
| **Apple Pay** | 1,230 | **30.00%** | AED 6.48 | AED 109,265.19 |

* **Express Wallet Advantage:** **Apple Pay** achieves the lowest abandonment rate (**30.00%**), outperforming **Cash on Delivery (54.94%)** by nearly 25 percentage points due to one-tap biometric authentication and zero COD handling surcharges.

---

## 💡 Prioritized Business Recommendations (To-Be Checkout Flow)

| Priority | Root Cause Targeted | Strategic Business & Product Intervention | Projected GMV Recovery |
| :--- | :--- | :--- | :--- |
| **P1** | Forced Account Registration (AED 167.4K) | Launch **1-Click Guest Checkout** with UAE Pass / Apple Pay / Google Pay express sign-in, deferring account creation to the post-purchase confirmation screen. | **AED 50K – 65K** (30%–40% recovery) |
| **P2** | Payment Timeouts & OTP Failures (AED 274.4K) | Implement **Smart Payment Routing** (instant fallback prompt to Apple Pay or Tabby/Tamara BNPL upon card timeout/OTP failure) and optimize Mobile Web gateway latency. | **AED 68K – 82K** (25%–30% recovery) |
| **P3** | Promo Code Abandonment (AED 133.0K) | Replace the prominent empty coupon box with a subtle *"Have a promo code?"* collapsible link and auto-apply eligible site-wide discounts inside the cart drawer. | **AED 33K – 45K** (25%–35% recovery) |
| **P4** | Shipping / COD Fee Shock (AED 39.9K) | Display upfront shipping estimates on the product/cart page and add a dynamic **"Add AED X more for FREE UAE Delivery"** progress bar for carts between AED 150–199. | **AED 14K – 18K** (35%–45% recovery) |

> **Projected Overall Impact:** Executing these four initiatives reduces the overall checkout abandonment rate from **40.70% to ~30%–32%**, unlocking **AED 165K–210K in incremental recovered GMV** per 5,000 checkout sessions without increasing customer acquisition spend.

---

## 🛠️ Tech Stack & Repository Structure

* **Python (`pandas`, `matplotlib`, `seaborn`):** Data cleaning, feature engineering, and 4-panel exploratory visual audit.
* **SQL (`SQLite`):** Multi-dimensional root cause queries across funnel stages, device/segment matrices, payment methods, and UAE emirates.
* **Power BI Desktop:** Interactive executive dashboard with custom DAX measures (`Funnel Sessions`, `Abandonment Rate %`, `Lost GMV (AED)`) and chronological funnel sorting.

```text
├── cleaned_ecommerce_checkout_data.csv   # Cleaned dataset (5,000 UAE checkout sessions)
├── ecommerce_checkout_data.csv           # Raw dataset
├── E-Commerce.ipynb                      # Python EDA & visual audit notebook
├── ecommerce_rca_queries.sql             # Standalone SQL Root Cause Analysis queries
├── Ecommerce.pbix                        # Interactive Power BI Desktop report
├── images/
│   ├── Ecommerce-1.png                   # Full Power BI executive dashboard screenshot
│   ├── ecommerce_eda_visuals.png         # Python 4-panel exploratory visual audit
│   ├── funnel_chart.png                  # Cumulative checkout funnel chart
│   ├── abandon_reasons.png               # Lost GMV by root cause bar chart
│   ├── device_segment_chart.png          # Abandonment rate by device & segment
│   └── payment_friction_table.png        # Payment gateway friction summary table
└── README.md                             # Project documentation & business recommendations
```
