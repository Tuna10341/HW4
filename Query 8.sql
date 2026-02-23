SELECT
  p.PlaylistId,
  p.Name,
  ROUND(SUM(t.Milliseconds) * 0.0000002777777778, 2) AS TotalHours
FROM playlists p
JOIN playlist_track pt ON pt.PlaylistId = p.PlaylistId
JOIN tracks t ON t.TrackId = pt.TrackId
WHERE p.Name IS NOT NULL
  AND t.Milliseconds IS NOT NULL
GROUP BY p.PlaylistId, p.Name
HAVING SUM(t.Milliseconds) * 0.0000002777777778 > 2.0
ORDER BY TotalHours DESC, p.PlaylistId;