SELECT
SO.title AS `Título`,
SO.duration_in_seconds AS `Duração`,
AL.title AS `Álbum`
FROM songs AS SO
INNER JOIN albums AS AL ON AL.id = SO.album_id
WHERE SO.duration_in_seconds >= 300 AND SO.duration_in_seconds <= 480
ORDER BY SO.duration_in_seconds ASC;