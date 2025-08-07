SELECT Security, COUNT(*) AS TotalRobberies, AVG(Amount) AS AvgAmount
FROM (
    SELECT r.BankName, r.City, b.Security, r.Amount
    FROM Robberies r
    JOIN Banks b ON r.BankName = b.BankName AND r.City = b.City
) AS RobberyDetails
GROUP BY Security;
