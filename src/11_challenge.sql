SELECT
  AL.title AS Album,
  AL.release_year AS `Ano de lançamento`,
  AR.name AS Artista
FROM artists AS AR
INNER JOIN albums AS AL ON AR.id = AL.artist_id
WHERE AL.title LIKE "%you%"
ORDER BY AL.release_year;