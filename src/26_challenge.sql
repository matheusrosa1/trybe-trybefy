SELECT
  AR.name AS `Artista`,
  COUNT(HP.id) AS `Quantidade de músicas reproduzidas`
FROM
  artists AS AR
INNER JOIN
  albums AS AL ON AR.id = AL.artist_id
INNER JOIN
  songs AS SO ON AL.id = SO.album_id
INNER JOIN
  history_play_songs AS HP ON SO.id = HP.song_id
GROUP BY
  AR.name
HAVING
  COUNT(HP.id) > 10
ORDER BY
  AR.name;
