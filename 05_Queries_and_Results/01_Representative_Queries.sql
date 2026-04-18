USE MusicStream;

-- Find all songs in the playlist “Global Mix”, together with their artists and genres.
SELECT 
    p.playlist_name,
    s.song_name,
    a.artist_name,
    g.genre_name
FROM Playlist p
JOIN PlaylistSong ps ON p.playlist_id = ps.playlist_id
JOIN Song s ON ps.song_id = s.song_id
JOIN SongArtist sa ON s.song_id = sa.song_id
JOIN Artist a ON sa.artist_id = a.artist_id
JOIN Genre g ON s.genre_id = g.genre_id
WHERE p.playlist_name = 'Global Mix'
ORDER BY s.song_name;

-- Count how many songs belong to each genre in the database.
SELECT 
    g.genre_name,
    COUNT(s.song_id) AS song_count
FROM Genre g
LEFT JOIN Song s ON g.genre_id = s.genre_id
GROUP BY g.genre_id, g.genre_name
ORDER BY g.genre_id;

-- Find the most played songs on the platform based on the play records.
SELECT 
    s.song_name,
    COUNT(pr.record_id) AS play_count
FROM Song s
JOIN PlayRecord pr ON s.song_id = pr.song_id
GROUP BY s.song_id, s.song_name
HAVING COUNT(pr.record_id) = (
    SELECT MAX(play_times)
    FROM (
        SELECT COUNT(*) AS play_times
        FROM PlayRecord
        GROUP BY song_id
    ) AS t
);

-- Show each user and the number of playlists created by that user.
SELECT 
    u.username,
    COUNT(p.playlist_id) AS playlist_count
FROM Users u
LEFT JOIN Playlist p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username
ORDER BY playlist_count DESC, u.username;

-- List all albums together with their artists and the number of songs contained in each album.
SELECT 
    al.album_name,
    ar.artist_name,
    COUNT(s.song_id) AS number_of_songs
FROM Album al
JOIN Artist ar ON al.artist_id = ar.artist_id
LEFT JOIN Song s ON al.album_id = s.album_id
GROUP BY al.album_id, al.album_name, ar.artist_name
ORDER BY al.album_id;

-- Find users who have listened to songs in more than one language, and show how many different languages each of them has listened to.
SELECT 
    u.username,
    COUNT(DISTINCT s.language) AS language_count
FROM Users u
JOIN PlayRecord pr ON u.user_id = pr.user_id
JOIN Song s ON pr.song_id = s.song_id
GROUP BY u.user_id, u.username
HAVING COUNT(DISTINCT s.language) > 1
ORDER BY language_count DESC, u.username;