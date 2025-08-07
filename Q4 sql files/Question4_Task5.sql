SELECT r.RobberId, r.Nickname, SUM(a.Share) AS earnings 
FROM Accomplices a 
JOIN Robbers r ON a.RobberId = r.RobberId 
GROUP BY r.RobberId, r.Nickname 
HAVING SUM(a.Share) >= 50000 
ORDER BY earnings DESC;