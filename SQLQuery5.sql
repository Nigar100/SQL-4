Create DATABASE Spotify
USE Spotify

CREATE TABLE Artists 
(
    ArtistID INT PRIMARY KEY IDENTITY(1,1),
    ArtistName NVARCHAR(100)
);

CREATE TABLE Albums
(
    AlbumID INT PRIMARY KEY IDENTITY(1,1),
    AlbumName NVARCHAR(100),
    ArtistID INT,
    FOREIGN KEY (ArtistID) REFERENCES Artists(ArtistID)
);

CREATE TABLE Musics
(
    MusicID INT PRIMARY KEY IDENTITY(1,1),
    MusicName NVARCHAR(100),
    TotalSecond INT,
    AlbumID INT,
    ListenerCount INT,
    FOREIGN KEY (AlbumID) REFERENCES Albums(AlbumID)
);

CREATE VIEW vw_MusicDetails
AS
SELECT 
    M.MusicName AS Music_Name,
    M.TotalSecond AS Total_Seconds,
    A.ArtistName AS Artist_Name,
    AL.AlbumName AS Album_Name
FROM Musics M
JOIN Albums AL ON M.AlbumID = AL.AlbumID
JOIN Artists A ON AL.ArtistID = A.ArtistID;
   
SELECT * FROM vw_MusicDetails;

CREATE VIEW vw_AlbumSongCount
AS
SELECT 
    AL.AlbumName AS Album_Name,
    COUNT(M.MusicID) AS Song_Count
FROM Albums AL
LEFT JOIN Musics M ON AL.AlbumID = M.AlbumID
GROUP BY AL.AlbumName;

SELECT * FROM vw_AlbumSongCount;

CREATE PROCEDURE sp_GetMusicsByListenerAndAlbum
    @listenerCount INT,
    @search NVARCHAR(100)
AS
BEGIN
    SELECT 
        M.MusicName AS Music_Name,
        M.ListenerCount,
        AL.AlbumName AS Album_Name
    FROM Musics M
    JOIN Albums AL ON M.AlbumID = AL.AlbumID
    WHERE 
        M.ListenerCount > @listenerCount
        AND AL.AlbumName LIKE '%' + @search + '%';
END;

EXEC sp_GetMusicsByListenerAndAlbum @listenerCount = 5000000, @search = 'Curtain';


