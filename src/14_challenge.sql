SELECT
AR.name AS `Artista`,
GROUP_CONCAT(AL.title) AS `Álbuns`
FROM albums AS AL
INNER JOIN artists AS AR ON AR.id = AL.artist_id
GROUP BY AR.id
ORDER BY AR.name;