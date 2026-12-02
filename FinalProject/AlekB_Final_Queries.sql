-- Query 1: Inserting a song
INSERT INTO artists("ArtistName",songs_owned)
VALUES ('Crossfade',1);

INSERT INTO albums("AlbumTitle","AlbumDate",tracks)
VALUES ('Crossfade','2004-05-11',10);

INSERT INTO publisher("PublisherName")
VALUES ('Columbia');

INSERT INTO songs(artist,title,album,genre,release_date,publisher)
VALUES ('Crossfade','So Far Away','Crossfade','Alternative Rock','2004-05-11','Columbia');

-- Query 2: Joining tables
select songs.artist, songs.album, albums."AlbumTitle", albums."AlbumDate", albums.tracks
FROM songs
INNER JOIN albums
ON songs.album = albums."AlbumTitle";

-- Query 3: Aggregating song counts
select SUM(songs_owned) from artists;

-- Query 4: Using a WHERE clause
select * from albums
WHERE tracks > 1;

-- Yeah I couldn't come up with a fifth. Can't believe I expected to work on my Webapp final today too