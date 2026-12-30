SELECT
  shipping_method,
  COUNT(*) AS total_deliveries,
  SUM(delayed_flag) AS late_deliveries,
  ROUND(AVG(delayed_flag) * 100, 2) AS late_percentage,
  ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM `ecommerce.shipments`
WHERE actual_delivery_date IS NOT NULL
GROUP BY shipping_method
ORDER BY late_percentage DESC;

-- FINDING: SAME-DAY DELIVERIES ARE LATE MOST OFTEN (57.56%), FOLLOWED BY STANDARD (54.87%), WHILE NEXT-DAY IS LATE LEAST OFTEN (10.87%).
