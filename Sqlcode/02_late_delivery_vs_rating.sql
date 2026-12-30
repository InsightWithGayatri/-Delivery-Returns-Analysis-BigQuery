SELECT
  IF(s.delayed_flag = 1, 'Late', 'On time') AS delivery,
  COUNT(*) AS total_reviews,
  ROUND(AVG(r.rating), 2) AS avg_rating,
  ROUND(AVG(IF(r.rating <= 2, 1, 0)) * 100, 2) AS bad_review_percentage
FROM `ecommerce.shipments` AS s
JOIN `ecommerce.customer_reviews` AS r
  ON s.order_id = r.order_id
GROUP BY delivery
ORDER BY avg_rating;

-- FINDING: LATE DELIVERIES GET A LOWER AVERAGE RATING (3.37 VS 3.93), AND BAD REVIEWS ARE ABOUT 3.4 TIMES AS COMMON (15.13% VS 4.47%).
