SELECT RobberId, Nickname, (Age - NoYears) AS YearsFree
FROM Robbers
WHERE NoYears > Age / 2;
