SELECT
AL.title AS `Álbum`,
SUM(SO.duration_in_seconds) AS `Duração`
FROM songs AS SO
INNER JOIN albums AS AL ON AL.id = SO.album_id
GROUP BY AL.title
ORDER BY SUM(SO.duration_in_seconds) DESC;