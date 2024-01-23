SELECT
SO.title AS `Título`,
SO.duration_in_seconds AS `Duração`
FROM songs AS SO
WHERE SO.duration_in_seconds <= 240
ORDER BY SO.duration_in_seconds ASC;