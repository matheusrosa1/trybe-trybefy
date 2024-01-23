SELECT
AR.name AS `Artista`,
AL.title AS `Álbum`,
SO.title AS `Música`
FROM songs AS SO
INNER JOIN albums AS AL ON AL.id = SO.album_id
INNER JOIN artists AS AR ON AR.id = AL.artist_id
WHERE AR.name <> 'The Beatles'
ORDER BY AR.name, AL.title, SO.title;