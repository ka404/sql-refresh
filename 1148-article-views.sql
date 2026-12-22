-- 1. Authors who viewed at least one of their own articles (DISTINCT)
SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id;

-- 2. Same result using GROUP BY
SELECT author_id AS id
FROM Views
WHERE author_id = viewer_id
GROUP BY author_id
ORDER BY id;

-- 3. Number of own-article views per author
SELECT author_id AS id,
       COUNT(*) AS views_count
FROM Views
WHERE author_id = viewer_id
GROUP BY author_id
ORDER BY id;

-- 4. Authors with at least two own-article views (HAVING)
SELECT author_id AS id,
       COUNT(*) AS views_count
FROM Views
WHERE author_id = viewer_id
GROUP BY author_id
HAVING COUNT(*) > 1
ORDER BY id;
