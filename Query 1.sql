SELECT DISTINCT c.LastName, c.Email
FROM customers c
JOIN invoices i ON i.CustomerId = c.CustomerId
WHERE c.LastName IS NOT NULL
  AND c.Email IS NOT NULL;