-- Day 01

-- Part 1
CREATE TEMP VIEW counts AS
SELECT line::bigint AS id, count(*) AS n
FROM input
WHERE line <> ''
GROUP BY 1;

CREATE TEMP VIEW top3 AS
SELECT id, n
FROM counts
ORDER BY n DESC
LIMIT 3;

SELECT * FROM top3;

WITH ids AS (
  SELECT array_agg(id) AS a FROM top3
)
SELECT a[1] * a[2] * a[3] AS part1
FROM ids;

-- Part 2
CREATE TEMP VIEW bottom3 AS
SELECT id, n
FROM counts
ORDER BY n ASC
LIMIT 3;

SELECT * FROM bottom3;

WITH ids AS (
  SELECT array_agg(id) AS a FROM bottom3
)
SELECT a[1] * a[2] * a[3] AS part2
FROM ids;
