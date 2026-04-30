1. Original Functional Dependencies
Users:
UserID → Name, Email, CreatedDate

Movies:
MovieID → Title, Genre, ReleaseYear, Rating

WatchHistory:
WatchID → UserID, MovieID, WatchDate, WatchDuration

2. Anomaly Identification
Update Anomaly:
User information may be repeated across multiple records, leading to inconsistency.

Insertion Anomaly:
Cannot insert a watch history record without an existing user and movie.

Deletion Anomaly:
Deleting a watch history record may remove important viewing information.

3. Decomposition Steps
No decomposition is required.

All tables satisfy 3NF and BCNF because every determinant is a primary key.

4. Final Relational Schema
Users(UserID, Name, Email, CreatedDate)

Movies(MovieID, Title, Genre, ReleaseYear, Rating)

WatchHistory(WatchID, UserID, MovieID, WatchDate, WatchDuration)
