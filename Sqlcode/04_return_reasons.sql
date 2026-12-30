SELECT
  p.category,
  r.return_reason,
  COUNT(*) AS total_returns,
  ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (PARTITION BY p.category), 2) AS reason_percentage
FROM `ecommerce.returns` AS r
JOIN `ecommerce.products` AS p ON r.product_id = p.product_id
WHERE p.category IN ('Footwear', 'Fashion')
GROUP BY p.category, r.return_reason
ORDER BY p.category, total_returns DESC;

-- FINDING: SIZE ISSUE IS THE TOP RETURN REASON FOR FASHION (17.9%) AND FOOTWEAR (18.76%), CLOSELY FOLLOWED BY PRODUCT DAMAGE.
