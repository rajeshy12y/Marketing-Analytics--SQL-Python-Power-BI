SELECT ProductID,ProductName,Price
	,CASE 
		WHEN Price<100 THEN 'Low'
		WHEN Price BETWEEN 100 AND 200 THEN 'Medium'
		ELSE 'High'
		END AS PriceCategory
FROM dbo.products;

