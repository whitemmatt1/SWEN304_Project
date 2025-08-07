SELECT 
    (SELECT AVG(Share) FROM Accomplices WHERE City = 'Chicago') AS Chicago_Avg_Share,

    (SELECT AVG(Share) 
     FROM Accomplices 
     WHERE City IN (
         SELECT City
         FROM (
             SELECT City, AVG(Share) AS AvgShare
             FROM Accomplices
             WHERE City <> 'Chicago'
             GROUP BY City
             ORDER BY AvgShare DESC
             LIMIT 1
         ) AS TopCity
     )
    ) AS Other_Avg_Share;
