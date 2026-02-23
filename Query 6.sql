SELECT DISTINCT ar.Name AS ArtistName
FROM playlists p
JOIN playlist_track pt ON pt.PlaylistId = p.PlaylistId
JOIN tracks t ON t.TrackId = pt.TrackId
JOIN media_types mt ON mt.MediaTypeId = t.MediaTypeId
JOIN albums al ON al.AlbumId = t.AlbumId
JOIN artists ar ON ar.ArtistId = al.ArtistId
WHERE p.Name IS NOT NULL
  AND ar.Name IS NOT NULL
  AND mt.Name IS NOT NULL
  AND p.Name IN ('Brazilian Music', 'Grunge')
  AND mt.Name LIKE 'MPEG%';