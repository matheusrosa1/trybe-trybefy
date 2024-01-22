SELECT full_name AS 'Nome completo',
email AS 'E-mail',
name AS 'Plano'
FROM users
INNER JOIN plans ON plans.id = users.plan_id
ORDER BY full_name;