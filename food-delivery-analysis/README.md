# Food Delivery Orders Analysis (MySQL)

Analysis of 30 regional food delivery orders across **Varanasi, Lucknow, and Kanpur** (`food_delivery_db` -> `orders`).

## What I Built
- Created the `orders` schema with order date, city, restaurant, category, payment mode, status, order value, and delivery time.
- Inserted sample order records including cancelled orders (`NULL` delivery time) to handle real-world edge cases.
- Wrote SQL queries to analyze:
  1. City-wise total orders and delivered revenue
  2. Payment mode split (UPI, COD, Card)
  3. Average delivery time by food category (delivered orders only)

## Key Observations
- **Delivery speed gap:** Street Food averaged the fastest deliveries (21.8 mins), whereas Chinese took the longest (45.0 mins).
- **Data hygiene:** Excluded cancelled orders when calculating average delivery time so `NULL` values did not skew turnaround metrics.

## Files
- `food_delivery_analysis.sql` — Schema, inserts, and analytical queries
