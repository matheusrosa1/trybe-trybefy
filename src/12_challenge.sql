SELECT
  AR.name AS `Artista`,
  COUNT(AL.id) AS `Quantidade de álbuns`
FROM artists AS AR
INNER JOIN albums AS AL ON AR.id = AL.artist_id
GROUP BY AR.name
ORDER BY COUNT(AL.id) DESC, AR.name;
