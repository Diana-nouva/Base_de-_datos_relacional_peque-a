 CREATE TABLE singers (
id INTEGER PRIMARY KEY, 
name TEXT, 
age INTEGER,
band_name TEXT);

INSERT INTO singers VALUES (1, "Felix", 23, "Stray Kids");

INSERT INTO singers VALUES (2, "Hyunjin", 24, "Stray Kids");

INSERT INTO singers VALUES (3, "Lee Know", 25, "Stray Kids");

INSERT INTO singers VALUES (4, "Bang Chan", 26, "Stray Kids");

INSERT INTO singers VALUES (5, "Han", 23, "Stray Kids");

INSERT INTO singers VALUES (6, "I.N", 23, "Stray Kids");

INSERT INTO singers VALUES (7, "Lisa", 27, "Black Pink");

INSERT INTO singers VALUES (8, "Jennie", 28, "Black Pink");

INSERT INTO singers VALUES (9, "Hwasa", 28, "Mamamoo");

CREATE TABLE beginning_of_his_career (
id INTEGER PRIMARY KEY,
start_year INTEGER,
singer_name TEXT);

INSERT INTO beginning_of_his_career VALUES (1 ,2018, "Felix" );
INSERT INTO beginning_of_his_career VALUES (2, 2016, "Lisa");
INSERT INTO beginning_of_his_career VALUES (3, 2016, "Jennie");
INSERT INTO beginning_of_his_career VALUES (4, 2014, "Mamamoo");

CREATE TABLE band_genres(
genre TEXT,
band_name TEXT);

INSERT INTO band_genres VALUES (" K-pop, Dance, Hip Hop, Pop, Balada, Funk, Blues, Soul", "Mamamoo");
INSERT INTO band_genres VALUES ("K-Pop", "Black Pink");
INSERT INTO band_genres VALUES ("K-Pop", "Stray Kids");


SELECT s.name, b.start_year 
FROM singers s
JOIN beginning_of_his_career b ON s.name = b.singer_name;


SELECT s.name, g.genre 
FROM singers s
JOIN band_genres g ON s.band_name = g.band_name;
