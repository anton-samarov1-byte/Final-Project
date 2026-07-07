DROP TABLE IF EXISTS dwh.dim_playlist;

CREATE TABLE dwh.dim_playlist AS
SELECT
    pt.*,
    p.name AS playlist_name
FROM playlisttrack pt
LEFT JOIN playlist p
    ON pt.playlistid = p.playlistid;

SELECT *
FROM dwh.dim_playlist
LIMIT 10;