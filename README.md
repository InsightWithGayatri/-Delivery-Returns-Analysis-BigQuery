# 🚚 E-Commerce Delivery, Returns & Reviews Analysis

A BigQuery SQL project on **why deliveries, returns and reviews go wrong**.

| ⏱️ Late deliveries | ⭐ Rating: late vs on time | ↩️ Highest return rate |
|:---:|:---:|:---:|
| **42.9%** | **3.37 vs 3.93** | **Footwear 9.77%** |

## 🔍 Key findings
- Same-Day (57.56%) and Standard (54.87%) deliveries are late most often
- Late deliveries are linked to more bad reviews (15.13% vs 4.47%)
- Footwear and Fashion have the highest return rates
- Size issue is their top return reason, closely followed by product damage
- All 7 warehouses have similar late rates (41.98% to 43.64%)

## 📸 Results

<details>
<summary><b>🚚 Late deliveries by shipping method</b></summary>

![Late by method](images/late_by_method.png)
</details>

<details>
<summary><b>⭐ Late vs on-time ratings</b></summary>

![Late vs rating](images/late_vs_rating.png)
</details>

<details>
<summary><b>↩️ Return rate by category</b></summary>

![Return rate](images/return_rate.png)
</details>

## 💡 Recommendations
1. Review Same-Day and Standard delivery promises
2. Add clear size charts for Footwear and Fashion
3. Improve packaging to reduce damage
4. Fix the delivery process across all warehouses

## 📁 Queries
| File | Question |
|---|---|
| `01_late_deliveries_by_method.sql` | Which shipping method is late most often? |
| `02_late_delivery_vs_rating.sql` | Do late orders get lower ratings? |
| `03_return_rate_by_category.sql` | Which categories are returned most? |
| `04_return_reasons.sql` | Why are they returned? |
| `05_warehouse_performance.sql` | Do warehouses differ? |

## 🛠️ Tools and skills
Google BigQuery · Joins · CTEs · Window functions · Aggregations

## 📦 Dataset
[Indian E-Commerce dataset (Kaggle)](https://www.kaggle.com/code/tolstoyjustin/festival-shifted-net-demand-forecasting/input). The data is **synthetic**, so findings don't describe a real company.

To run: upload `shipments`, `orders`, `order_items`, `products`, `returns` and `customer_reviews` into a BigQuery dataset named `ecommerce`.

---
👩‍💻 **Gayatri Choudhary** · [GitHub](https://github.com/InsightWithGayatri) · [LinkedIn](https://linkedin.com/in/gayatri-choudhary16)
