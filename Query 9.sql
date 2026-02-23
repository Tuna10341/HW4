WITH spent AS (
  SELECT
    e.EmployeeId,
    e.LastName AS RepLastName,
    c.CustomerId,
    c.LastName AS CustomerLastName,
    c.Email,
    SUM(i.Total) AS TotalSpent
  FROM employees e
  JOIN customers c ON c.SupportRepId = e.EmployeeId
  JOIN invoices i ON i.CustomerId = c.CustomerId
  WHERE e.LastName IS NOT NULL
    AND c.LastName IS NOT NULL
    AND c.Email IS NOT NULL
    AND i.Total IS NOT NULL
  GROUP BY e.EmployeeId, e.LastName, c.CustomerId, c.LastName, c.Email
),
ranked AS (
  SELECT
    EmployeeId,
    RepLastName,
    CustomerId,
    CustomerLastName,
    Email,
    TotalSpent,
    DENSE_RANK() OVER (PARTITION BY EmployeeId ORDER BY TotalSpent DESC) AS SpendRank
  FROM spent
)
SELECT
  EmployeeId,
  RepLastName,
  CustomerId,
  CustomerLastName,
  Email,
  TotalSpent,
  SpendRank
FROM ranked
WHERE SpendRank <= 3
ORDER BY EmployeeId, SpendRank, CustomerId;