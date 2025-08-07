SELECT r.RobberId, r.Nickname
FROM Robbers r
WHERE NOT EXISTS (
    SELECT 1
    FROM Accomplices a
    JOIN HasAccounts ha ON a.RobberId = ha.RobberId
    WHERE a.BankName = ha.BankName
      AND a.City = ha.City
      AND r.RobberId = a.RobberId
);
