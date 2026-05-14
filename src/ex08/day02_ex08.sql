SELECT person.name
FROM person
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON menu.id = person_order.menu_id
WHERE (address = 'Samara' OR address = 'Moscow') AND (
    pizza_name LIKE 'pepperoni%' OR pizza_name LIKE 'mushroom%') AND (
    gender = 'male')
ORDER BY name DESC;