SELECT DISTINCT p.BankName, p.City
FROM Plans p
WHERE NOT EXISTS (
    SELECT 1
    FROM Robberies r
    WHERE p.BankName = r.BankName
      AND p.City = r.City
      AND EXTRACT(YEAR FROM p.PlannedDate) = EXTRACT(YEAR FROM r.Date)
);
