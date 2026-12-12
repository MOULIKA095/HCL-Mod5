1.
  
  SELECT 
    O.OrderID,
    C.CustomerName,
    C.City,
    O.Amount
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;



2.


SELECT 
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;


3.

SELECT 
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    ISNULL(SUM(O.Amount), 0) AS TotalAmountSpent
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName;
