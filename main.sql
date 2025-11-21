SELECT name, description
FROM categories
WHERE parent_id IS NULL;


SELECT 
    c.id AS parent_id,
    c.name AS parent_name,
    COUNT(sub.id) AS subcategory_count
FROM categories c
LEFT JOIN categories sub ON sub.parent_id = c.id
WHERE c.parent_id IS NULL
GROUP BY c.id, c.name;


SELECT *
FROM categories
WHERE created_at > '2024-01-16'
ORDER BY created_at;


SELECT c.*
FROM categories c
JOIN categories p ON c.parent_id = p.id
WHERE p.name = 'Elektronika';


SELECT id, name, created_at
FROM categories
WHERE name LIKE '%lar';


SELECT *
FROM categories
ORDER BY created_at
LIMIT 3;
