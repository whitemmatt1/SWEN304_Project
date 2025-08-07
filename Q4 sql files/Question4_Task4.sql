SELECT DISTINCT ha.BankName, ha.City 
FROM Hasaccounts ha 
JOIN Robbers r ON ha.RobberId = r.RobberId 
WHERE r.Nickname = 'Al Capone';