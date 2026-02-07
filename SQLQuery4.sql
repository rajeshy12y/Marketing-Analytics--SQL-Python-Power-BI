SELECT * FROM dbo.engagement_data;


SELECT EngagementID,
	   ContentID, CampaignId,ProductID,
	   UPPER(REPLACE(REPLACE(ContentType,'Socialmedia','Social Media'),'SOCIALMEDIA','Social Media')) AS ContentType,
	   LEFT(ViewsClicksCombined,CHARINDEX('-',ViewsClicksCombined)-1) AS Views,
	   RIGHT(ViewsClicksCombined,LEN(ViewsClicksCombined) - CHARINDEX('-',ViewsClicksCombined)) AS Clicks,
	   Likes,
	   FORMAT(EngagementDate,'dd.MM.yyyy') AS EngagementDate
FROM dbo.engagement_data
WHERE ContentType!='Newsletter';