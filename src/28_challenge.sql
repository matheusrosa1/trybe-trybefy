SELECT
  US.full_name AS `Pessoa usuária`,
  COUNT(artist_id) AS `Artistas que segue`
FROM artists_followers AS AF 
INNER JOIN users AS US ON AF.user_id = US.id
GROUP BY US.full_name
ORDER BY US.full_name;