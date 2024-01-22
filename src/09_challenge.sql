SELECT name AS 'Plano',
COUNT(plan_id) AS 'Quantidade de usuários'
FROM users
INNER JOIN plans ON plans.id = users.plan_id
GROUP BY name
ORDER BY name;