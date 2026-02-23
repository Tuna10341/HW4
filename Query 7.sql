SELECT COUNT(*) AS ArtistsWithAtLeast10MpegTracks
FROM (
  SELECT ar.ArtistId
  FROM artists ar
  JOIN albums al ON al.ArtistId = ar.ArtistId
  JOIN tracks t ON t.AlbumId = al.AlbumId
  JOIN media_types mt ON mt.MediaTypeId = t.MediaTypeId
  WHERE ar.Name IS NOT NULL
    AND mt.Name IS NOT NULL
    AND mt.Name LIKE 'MPEG%'
  GROUP BY ar.ArtistId
  HAVING COUNT(t.TrackId) >= 10
) x;