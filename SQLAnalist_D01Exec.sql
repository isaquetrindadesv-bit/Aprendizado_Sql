--Quest 1

SELECT DISTINCT City AS Cidades_Clientes, 
COUNT(DiSTINCT City) AS Confirmaccao
FROM SalesLT.Address
GROUP BY City


--Quest 2

SELECT  COUNT(DISTINCT City) AS Cidades_Clientes 
FROM SalesLT.Address AS a

INNER JOIN SalesLT.CustomerAddress AS ca
ON a.AddressID = ca.AddressID

INNER JOIN SalesLT.Customer AS c
ON ca.CustomerID = c.CustomerID

WHERE c.CustomerID = ca.CustomerID


--Quest 3





