WITH sold AS (
  SELECT p.category, COUNT(*) AS items_sold
  FROM `ecommerce.order_items` AS oi
  JOIN `ecommerce.orders` AS o ON oi.order_id = o.order_id
  JOIN `ecommerce.products` AS p ON oi.product_id = p.product_id
  WHERE o.order_status IN ('Delivered', 'Returned')
  GROUP BY p.category
),
returned AS (
  SELECT p.category, COUNT(*) AS items_returned
  FROM `ecommerce.returns` AS r
  JOIN `ecommerce.products` AS p ON r.product_id = p.product_id
  GROUP BY p.category
)
SELECT
  s.category,
  s.items_sold,
  r.items_returned,
  ROUND(r.items_returned * 100 / s.items_sold, 2) AS return_percentage
FROM sold AS s
JOIN returned AS r ON s.category = r.category
ORDER BY return_percentage DESC;

-- FINDING: FOOTWEAR (9.77%) AND FASHION (8.49%) HAVE THE HIGHEST RETURN RATES, WHILE GROCERY HAS THE LOWEST (2.88%).
