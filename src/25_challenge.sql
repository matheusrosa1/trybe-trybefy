SELECT
  AL.title AS `Álbum`,
  COUNT(HP.id) AS `Quantidade de músicas reproduzidas`
FROM songs AS SO
INNER JOIN history_play_songs AS HP ON SO.id = HP.song_id
INNER JOIN albums AS AL ON AL.id = SO.album_id
GROUP BY AL.title
ORDER BY COUNT(HP.id) DESC, AL.title
LIMIT 5;