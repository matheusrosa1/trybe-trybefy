SELECT
  AR.name AS `Artista`
FROM artists_followers AS ARF
INNER JOIN artists AS AR ON AR.id = ARF.artist_id
GROUP BY AR.name
ORDER BY COUNT(ARF.artist_id) DESC
LIMIT 1;