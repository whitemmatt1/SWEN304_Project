SELECT BankName, City 
FROM Banks 
Where (BankName, City) NOT IN ( 
    SELECT BankName, City
    FROM Robberies
);