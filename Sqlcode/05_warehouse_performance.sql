SELECT
  warehouse_city,
  COUNT(*) AS total_deliveries,
  ROUND(AVG(delayed_flag) * 100, 2) AS late_percentage,
  ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM `ecommerce.shipments`
WHERE actual_delivery_date IS NOT NULL
GROUP BY warehouse_city
ORDER BY late_percentage DESC;

-- FINDING: LATE DELIVERY RATES ARE SIMILAR ACROSS ALL 7 WAREHOUSES (41.98% TO 43.64%), SO THE DELAY IS NOT LIMITED TO ONE LOCATION.
