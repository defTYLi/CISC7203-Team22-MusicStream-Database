USE MusicStream;

-- =========================
-- 1. Genre
-- =========================
INSERT INTO Genre (genre_id, genre_name, description) VALUES
(1, 'No Lyrics', 'Instrumental music without lyrics'),
(2, 'Chinese', 'Songs performed in Chinese'),
(3, 'English', 'Songs performed in English'),
(4, 'Russian', 'Songs performed in Russian'),
(5, 'Japanese', 'Songs performed in Japanese');

-- =========================
-- 2. Users
-- =========================
INSERT INTO Users (user_id, username, gender, birthday, register_date, membership_type) VALUES
(101, 'emma_wang', 'Female', '2002-04-12', '2024-09-01', 'Student Premium'),
(102, 'daniel_liu', 'Male', '2000-11-05', '2024-09-03', 'Free'),
(103, 'sophia_chen', 'Female', '2001-07-21', '2024-09-10', 'Premium'),
(104, 'ryan_zhao', 'Male', '1999-02-18', '2024-09-15', 'Free'),
(105, 'olivia_lin', 'Female', '2003-01-30', '2024-09-18', 'Premium'),
(106, 'mason_he', 'Male', '2001-09-09', '2024-09-20', 'Family');

-- =========================
-- 3. Artist
-- =========================
INSERT INTO Artist (artist_id, artist_name, country, debut_date) VALUES
(201, 'Jay Chou', 'Taiwan', '2000-11-07'),
(202, 'Teresa Teng', 'Taiwan', '1967-01-01'),
(203, 'Adele', 'United Kingdom', '2008-01-28'),
(204, 'Taylor Swift', 'United States', '2006-10-24'),
(205, 't.A.T.u.', 'Russia', '1999-01-01'),
(206, 'Joe Hisaishi', 'Japan', '1981-01-01'),
(207, 'Kenshi Yonezu', 'Japan', '2012-05-16');

-- =========================
-- 4. Album
-- =========================
INSERT INTO Album (album_id, album_name, release_date, language, company_name, artist_id) VALUES
(301, 'Still Fantasy', '2006-09-05', 'Chinese', 'Alfa Music', 201),
(302, 'I Only Care About You', '1987-01-01', 'Chinese', 'PolyGram', 202),
(303, '25', '2015-11-20', 'English', 'XL Recordings', 203),
(304, '1989', '2014-10-27', 'English', 'Big Machine Records', 204),
(305, '200 on the Opposite Lane', '2001-05-21', 'Russian', 'Universal Music Russia', 205),
(306, 'Spirited Away Soundtrack', '2001-07-18', 'No Lyrics', 'Studio Ghibli Records', 206),
(307, 'Stray Sheep', '2020-08-05', 'Japanese', 'Sony Music Labels', 207);

-- =========================
-- 5. Song
-- =========================
INSERT INTO Song (song_id, song_name, duration, language, album_id, genre_id) VALUES
(401, 'Blue and White Porcelain', 239, 'Chinese', 301, 2),
(402, 'Chrysanthemum Terrace', 273, 'Chinese', 301, 2),
(403, 'I Only Care About You', 210, 'Chinese', 302, 2),

(404, 'Hello', 295, 'English', 303, 3),
(405, 'Send My Love', 223, 'English', 303, 3),
(406, 'Blank Space', 231, 'English', 304, 3),
(407, 'Style', 231, 'English', 304, 3),

(408, 'I Have Lost My Mind', 235, 'Russian', 305, 4),
(409, 'Do Not Believe, Do Not Fear, Do Not Ask', 210, 'Russian', 305, 4),

(410, 'One Summer Day', 258, 'No Lyrics', 306, 1),
(411, 'A Town with an Ocean View', 194, 'No Lyrics', 306, 1),

(412, 'Lemon', 255, 'Japanese', 307, 5),
(413, 'Flamingo', 237, 'Japanese', 307, 5);

-- =========================
-- 6. Playlist
-- =========================
INSERT INTO Playlist (playlist_id, playlist_name, create_date, description, user_id) VALUES
(501, 'Late Night Study', '2024-10-01', 'Soft and focused songs for evening study sessions', 101),
(502, 'Classic Chinese Favorites', '2024-10-03', 'Well-known Chinese songs with strong nostalgia', 103),
(503, 'Pop Energy Boost', '2024-10-05', 'Upbeat pop tracks for commuting and exercise', 102),
(504, 'Instrumental Peace', '2024-10-08', 'Instrumental tracks for reading and relaxation', 105),
(505, 'Global Mix', '2024-10-10', 'A multilingual playlist with songs from different regions', 106);

-- =========================
-- 7. SongArtist
-- =========================
INSERT INTO SongArtist (song_id, artist_id) VALUES
(401, 201),
(402, 201),
(403, 202),
(404, 203),
(405, 203),
(406, 204),
(407, 204),
(408, 205),
(409, 205),
(410, 206),
(411, 206),
(412, 207),
(413, 207);

-- =========================
-- 8. PlaylistSong
-- =========================
INSERT INTO PlaylistSong (playlist_id, song_id) VALUES
-- Late Night Study
(501, 404),
(501, 410),
(501, 411),
(501, 412),

-- Classic Chinese Favorites
(502, 401),
(502, 402),
(502, 403),

-- Pop Energy Boost
(503, 405),
(503, 406),
(503, 407),
(503, 408),

-- Instrumental Peace
(504, 410),
(504, 411),

-- Global Mix
(505, 401),
(505, 404),
(505, 408),
(505, 410),
(505, 412),
(505, 413);

-- =========================
-- 9. PlayRecord
-- =========================
INSERT INTO PlayRecord (record_id, play_time, user_id, song_id) VALUES
(601, '2024-10-11 20:15:23', 101, 410),
(602, '2024-10-11 20:19:48', 101, 411),
(603, '2024-10-11 20:25:10', 101, 404),

(604, '2024-10-12 08:05:14', 102, 406),
(605, '2024-10-12 08:09:31', 102, 407),
(606, '2024-10-12 08:13:02', 102, 405),

(607, '2024-10-12 21:10:55', 103, 401),
(608, '2024-10-12 21:15:18', 103, 403),
(609, '2024-10-12 21:20:44', 103, 402),

(610, '2024-10-13 18:02:17', 104, 408),
(611, '2024-10-13 18:06:52', 104, 409),
(612, '2024-10-13 18:11:27', 104, 406),

(613, '2024-10-14 22:01:09', 105, 410),
(614, '2024-10-14 22:05:41', 105, 411),
(615, '2024-10-14 22:11:03', 105, 412),

(616, '2024-10-15 09:25:16', 106, 401),
(617, '2024-10-15 09:29:50', 106, 404),
(618, '2024-10-15 09:34:22', 106, 413),
(619, '2024-10-15 09:38:47', 106, 408);

-- Data correction: update country name
UPDATE Artist
SET country = 'Taiwan, China'
WHERE artist_id IN (201, 202);