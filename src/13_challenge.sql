SELECT
AR.name AS `Artista`
FROM artists AS AR 
INNER JOIN albums AS AL ON AR.id = AL.artist_id
GROUP BY AR.name
HAVING COUNT(AL.id) >= 3
ORDER BY AR.name;