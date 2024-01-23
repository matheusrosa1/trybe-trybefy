SELECT
AR.name AS `Artista`,
COUNT(SO.id) AS `Quantidade de músicas`
FROM songs AS SO
INNER JOIN albums AS AL ON AL.id = SO.album_id
INNER JOIN artists AS AR ON AR.id = AL.artist_id
GROUP BY AR.name
ORDER BY COUNT(SO.id) DESC, AR.name
LIMIT 3;