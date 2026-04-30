--  DDL (Schema Creation)
SELECT 'DDL Output' AS Message;

-- Drop tables in correct order (VERY IMPORTANT)
DROP TABLE IF EXISTS WatchHistory;
DROP TABLE IF EXISTS Movies;
DROP TABLE IF EXISTS Users;

-- Users Table
CREATE TABLE Users (
UserID INT PRIMARY KEY,
Name   VARCHAR(50) NOT NULL,
Email  VARCHAR(100) UNIQUE,
CreatedDate  DATE
);


-- Movies Table
CREATE TABLE Movies (
    MovieID 	INT PRIMARY KEY,
    Title 	VARCHAR(100),
    Genre 	VARCHAR(50),
    ReleaseYear 	INT,
    Rating 	DECIMAL(2,1)
);

-- WatchHistory Table
CREATE TABLE WatchHistory (
    WatchID 	INT PRIMARY KEY,
    UserID 	INT,
MovieID 	INT,
    WatchDate 	DATE,
    WatchDuration 	INT,
FOREIGN KEY (UserID)  REFERENCES Users(UserID),
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID)
);

-- Verify structure (will show empty tables)
SELECT * FROM Users;
SELECT * FROM Movies;
SELECT * FROM WatchHistory;

SELECT 'DML Output - Users' AS Message;
SELECT '====================' AS Message;
SELECT 'DML OUTPUT START' AS Message;

-- Insert Users
INSERT INTO Users VALUES
(1, 'Alice', 'alice@email.com', '2024-01-01'),
(2, 'Bob', 'bob@email.com', '2024-02-01'),
(3, 'Charlie', 'charlie@email.com', '2024-03-01'),
(4, 'David', 'david@email.com', '2024-04-01'),
(5, 'Eve', 'eve@email.com', '2024-05-01');

SELECT 'After INSERT Users' AS Message;
SELECT * FROM Users;

-- Insert Movies
INSERT INTO Movies VALUES
(1, 'Inception', 'Sci-Fi', 2010, 8.8),
(2, 'Titanic', 'Romance', 1997, 7.8),
(3, 'Avengers', 'Action', 2019, 8.5),
(4, 'Joker', 'Drama', 2019, 8.4),
(5, 'Frozen', 'Animation', 2013, 7.5);

SELECT 'After INSERT Movies' AS Message;
SELECT * FROM Movies;

-- Insert WatchHistory
INSERT INTO WatchHistory VALUES
(1, 1, 1, '2024-06-01', 120),
(2, 2, 2, '2024-06-02', 90),
(3, 3, 3, '2024-06-03', 110),
(4, 4, 4, '2024-06-04', 100),
(5, 5, 5, '2024-06-05', 95);

SELECT 'After INSERT WatchHistory' AS Message;
SELECT * FROM WatchHistory;

-- Update
UPDATE WatchHistory
SET WatchDate = '2024-07-01'
WHERE WatchID = 1;

SELECT 'FINAL CHECK WATCHHISTORY' AS Message;
SELECT * FROM WatchHistory;

-- Update metadata
UPDATE Users
SET CreatedDate = '2024-02-15'
WHERE UserID = 2;

SELECT 'FINAL CHECK USERS' AS Message;
SELECT * FROM Users;

-- Delete
DELETE FROM Movies
WHERE MovieID = 5;

SELECT 'FINAL CHECK MOVIES' AS Message;
SELECT * FROM Movies;

-- Add column
ALTER TABLE WatchHistory 
ADD HoursWatched DECIMAL(5,2);

-- Update column
UPDATE WatchHistory
SET HoursWatched = WatchDuration / 60.0;

SELECT * FROM WatchHistory;

-- Add UNIQUE
ALTER TABLE Movies ADD UNIQUE (Title);

SELECT * FROM Movies;

SELECT 'DML OUTPUT END' AS Message;
SELECT '====================' AS Message;

-- DQL (Queries)
SELECT 'DQL Output' AS Message;
SELECT '====================' AS Message;
SELECT 'DQL OUTPUT START' AS Message;

-- GROUP BY + HAVING
SELECT Genre, COUNT(*) AS MovieCount
FROM Movies
GROUP BY Genre
HAVING COUNT(*) > 1;

-- MAX + JOIN + GROUP BY
SELECT Users.Name, MAX(WatchDuration) AS MaxDuration
FROM Users
JOIN WatchHistory ON Users.UserID = WatchHistory.UserID
GROUP BY Users.Name;

-- UPPER + EXTRACT
SELECT UPPER(Name) AS UpperName, YEAR(CreatedDate) AS YearJoined
FROM Users;

-- COUNT + JOIN + GROUP BY + ORDER BY + LIMIT	
SELECT Users.Name, COUNT(*) AS WatchCount
FROM Users
JOIN WatchHistory ON Users.UserID = WatchHistory.UserID
GROUP BY Users.Name
ORDER BY COUNT(*) DESC
LIMIT 3;

-- DISTINCT + WHERE + NOT + JOIN	
SELECT DISTINCT Genre
FROM Movies
JOIN WatchHistory ON Movies.MovieID = WatchHistory.MovieID
WHERE WatchDuration > 90;

-- EXTRACT + COUNT + GROUP BY + ORDER BY
SELECT YEAR(WatchDate) AS Year, COUNT(*) AS TotalViews
FROM WatchHistory
GROUP BY YEAR(WatchDate)
ORDER BY COUNT(*) DESC;

-- WHERE NOT IN + WHERE
SELECT Name
FROM Users
WHERE UserID NOT IN (
    SELECT UserID FROM WatchHistory
);

-- JOIN + WHERE + ORDER BY
SELECT Users.Name, Movies.Title
FROM Users
JOIN WatchHistory ON Users.UserID = WatchHistory.UserID
JOIN Movies ON Movies.MovieID = WatchHistory.MovieID
ORDER BY Users.Name;

-- AVG + WHERE + NOT NULL
SELECT AVG(Rating) AS AvgRating
FROM Movies
WHERE Rating IS NOT NULL;

SELECT 'DQL OUTPUT END' AS Message;
SELECT '====================' AS Message;
