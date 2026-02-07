SELECT * FROM dbo.customer_reviews;

SELECT ReviewID,CustomerID,ProductID,ReviewDate,Rating,
TRIM(REPLACE(ReviewText,'  ',' ')) AS ReviewText
FROM dbo.customer_reviews;