SELECT
  US.full_name AS `Nome`,
  COUNT(HP.id) AS `Quantidade de músicas reproduzidas`
FROM users AS US
INNER JOIN history_play_songs AS HP ON US.id = HP.user_id
INNER JOIN songs AS SO ON HP.song_id = SO.id
GROUP BY US.full_name
ORDER BY COUNT(HP.id) DESC, US.full_name;