WITH playlist_counts AS (
    SELECT
        p.playlistid,
        p.name,
        COUNT(pt.trackid) AS track_count
    FROM playlist p
    LEFT JOIN playlisttrack pt
        ON p.playlistid = pt.playlistid
    GROUP BY p.playlistid, p.name
)
SELECT *
FROM playlist_counts
ORDER BY track_count DESC;


--MAXIMUM TOP 1
WITH playlist_counts AS (
    SELECT
        p.playlistid,
        p.name,
        COUNT(pt.trackid) AS track_count
    FROM playlist p
    LEFT JOIN playlisttrack pt
        ON p.playlistid = pt.playlistid
    GROUP BY p.playlistid, p.name
)
SELECT *
FROM playlist_counts
ORDER BY track_count DESC
LIMIT 1;


--MINIMUM TOP 1

WITH playlist_counts AS (
    SELECT
        p.playlistid,
        p.name,
        COUNT(pt.trackid) AS track_count
    FROM playlist p
    LEFT JOIN playlisttrack pt
        ON p.playlistid = pt.playlistid
    GROUP BY p.playlistid, p.name
)
SELECT *
FROM playlist_counts
ORDER BY track_count ASC
LIMIT 1;



--AVERAGE 
WITH playlist_counts AS (
    SELECT
        p.playlistid,
        COUNT(pt.trackid) AS track_count
    FROM playlist p
    LEFT JOIN playlisttrack pt
        ON p.playlistid = pt.playlistid
    GROUP BY p.playlistid
)
SELECT AVG(track_count)
FROM playlist_counts;