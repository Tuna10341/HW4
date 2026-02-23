SELECT DISTINCT ar.Name AS ArtistName
FROM artists ar
JOIN albums al ON al.ArtistId = ar.ArtistId
WHERE ar.Name IS NOT NULL
  AND al.Title IS NOT NULL
  AND LOWER(al.Title) LIKE '%symphony%';