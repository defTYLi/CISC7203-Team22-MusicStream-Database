CREATE TABLE Genre (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    birthday DATE,
    register_date DATE NOT NULL,
    membership_type VARCHAR(50)
);

CREATE TABLE Artist (
    artist_id INT PRIMARY KEY,
    artist_name VARCHAR(150) NOT NULL,
    country VARCHAR(100),
    debut_date DATE
);

CREATE TABLE Album (
    album_id INT PRIMARY KEY,
    album_name VARCHAR(150) NOT NULL,
    release_date DATE,
    language VARCHAR(50),
    company_name VARCHAR(150),
    artist_id INT NOT NULL,
    CONSTRAINT fk_album_artist
        FOREIGN KEY (artist_id) REFERENCES Artist(artist_id)
);

CREATE TABLE Song (
    song_id INT PRIMARY KEY,
    song_name VARCHAR(150) NOT NULL,
    duration INT,
    language VARCHAR(50),
    album_id INT NOT NULL,
    genre_id INT NOT NULL,
    CONSTRAINT fk_song_album
        FOREIGN KEY (album_id) REFERENCES Album(album_id),
    CONSTRAINT fk_song_genre
        FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);

CREATE TABLE Playlist (
    playlist_id INT PRIMARY KEY,
    playlist_name VARCHAR(150) NOT NULL,
    create_date DATE NOT NULL,
    description VARCHAR(255),
    user_id INT NOT NULL,
    CONSTRAINT fk_playlist_user
        FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE PlayRecord (
    record_id INT PRIMARY KEY,
    play_time DATETIME NOT NULL,
    user_id INT NOT NULL,
    song_id INT NOT NULL,
    CONSTRAINT fk_playrecord_user
        FOREIGN KEY (user_id) REFERENCES Users(user_id),
    CONSTRAINT fk_playrecord_song
        FOREIGN KEY (song_id) REFERENCES Song(song_id)
);

CREATE TABLE SongArtist (
    song_id INT NOT NULL,
    artist_id INT NOT NULL,
    PRIMARY KEY (song_id, artist_id),
    CONSTRAINT fk_songartist_song
        FOREIGN KEY (song_id) REFERENCES Song(song_id),
    CONSTRAINT fk_songartist_artist
        FOREIGN KEY (artist_id) REFERENCES Artist(artist_id)
);

CREATE TABLE PlaylistSong (
    playlist_id INT NOT NULL,
    song_id INT NOT NULL,
    PRIMARY KEY (playlist_id, song_id),
    CONSTRAINT fk_playlistsong_playlist
        FOREIGN KEY (playlist_id) REFERENCES Playlist(playlist_id),
    CONSTRAINT fk_playlistsong_song
        FOREIGN KEY (song_id) REFERENCES Song(song_id)
);