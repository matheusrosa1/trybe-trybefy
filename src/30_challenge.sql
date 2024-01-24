SELECT
  AR.name AS `Artista`,
  COUNT(ARF.user_id) as `Total de seguidores`
FROM artists AS AR
INNER JOIN artists_followers AS ARF ON AR.id = ARF.artist_id
GROUP BY AR.name
HAVING COUNT(ARF.user_id) < 5;
