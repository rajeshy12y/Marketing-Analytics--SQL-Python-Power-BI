SELECT * FROM dbo.customers;
SELECT * FROM dbo.geography;

SELECT c.CustomerID,
	   c.CustomerName,
	   c.Age,c.Email,c.Gender,
	   g.Country,g.City FROM dbo.customers c
LEFT JOIN dbo.geography g
ON c.GeographyID = g.GeographyID;