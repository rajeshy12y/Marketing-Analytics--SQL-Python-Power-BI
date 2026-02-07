SELECT * FROM dbo.customer_journey;

--Number of Duplicates
WITH CTE_Duplicates AS
(
SELECT JourneyID, CustomerID, ProductID, VisitDate,Stage,Action,Duration,
ROW_NUMBER() OVER(PARTITION BY CustomerID, ProductID, VisitDate,Stage,Action ORDER BY JourneyID) AS RowNumber
FROM dbo.customer_journey
)

SELECT COUNT(*) AS Duplicates FROM
CTE_Duplicates WHERE RowNumber>1; 

--*****************************************************************************************************************************

--No duplicate table
WITH CTE_Duplicates AS
(
SELECT JourneyID, CustomerID, ProductID, VisitDate,Stage,Action,Duration,
ROUND(AVG(Duration) OVER(PARTITION BY ProductID),2) AS avg_duration,
ROW_NUMBER() OVER(PARTITION BY CustomerID, ProductID, VisitDate,Stage,Action ORDER BY JourneyID) AS RowNumber
FROM dbo.customer_journey
)

SELECT JourneyID, CustomerID, ProductID, 
       FORMAT(VisitDate,'dd.MM.yyyy') AS VisitDate,
	   Stage,Action,
	   COALESCE(Duration,avg_duration) AS Duration
FROM CTE_Duplicates
WHERE RowNumber=1;




