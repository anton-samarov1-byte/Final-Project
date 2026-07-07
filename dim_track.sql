DROP TABLE IF EXISTS dwh.dim_track;

CREATE TABLE dwh.dim_track AS
SELECT
    t.trackid,
    t.name,

    t.albumid,
    a.title AS album_title,

    ar.artistid,
    ar.name AS artist_name,

    t.mediatypeid,
    mt.name AS media_type_name,

    t.genreid,
    g.name AS genre_name,

    t.composer,
    t.milliseconds,
    ROUND(t.milliseconds / 1000.0, 0) AS duration_seconds,

    LPAD(FLOOR((t.milliseconds / 1000) / 60)::TEXT,2,'0')
    || ':' ||
    LPAD(((t.milliseconds / 1000)::INT % 60)::TEXT,2,'0')
    AS duration_mm_ss,

    t.bytes,
    t.unitprice

FROM track t
LEFT JOIN album a
    ON t.albumid = a.albumid
LEFT JOIN artist ar
    ON a.artistid = ar.artistid
LEFT JOIN mediatype mt
    ON t.mediatypeid = mt.mediatypeid
LEFT JOIN genre g
    ON t.genreid = g.genreid;



SELECT
    trackid,
    name,
    artist_name,
    genre_name,
    duration_seconds,
    duration_mm_ss
FROM dwh.dim_track
LIMIT 20;