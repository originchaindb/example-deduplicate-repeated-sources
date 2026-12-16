-- Deduplicate repeated sources
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.handouts (id TEXT PRIMARY KEY, origin TEXT, body TEXT);

INSERT INTO unishop.handouts VALUES ('A', 'Guide', 'bring a pencil'), ('B', 'Guide', 'bring a pencil'), ('C', 'Poster', 'bring a notebook');

SELECT id, origin
FROM unishop.handouts
ORDER BY id;

SELECT DISTINCT origin, body
FROM unishop.handouts
ORDER BY origin;
