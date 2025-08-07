SELECT a.RobberId, r.Nickname, a.Share
FROM Accomplices a
JOIN Robbers r ON a.RobberId = r.RobberId
WHERE (a.BankName, a.City, a.Date) IN (
    SELECT BankName, City, Date
    FROM Robberies
    WHERE Amount = (SELECT MAX(Amount) FROM Robberies)
)
ORDER BY a.Share DESC;
