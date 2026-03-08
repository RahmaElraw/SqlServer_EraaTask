
CREATE DATABASE MOVIEDB;
GO
USE MOVIEDB;
GO

-- ACTOR TABLE
CREATE TABLE Actor
(
act_id INT PRIMARY KEY,
act_fname CHAR(20),
act_lname CHAR(20),
act_gender CHAR(1)
);

-- DIRECTOR TABLE
CREATE TABLE Director
(
dir_id INT PRIMARY KEY,
dir_fname CHAR(20),
dir_lname CHAR(20),
);

-- MOVIE TABLE
CREATE TABLE Movie
(
mov_id INT PRIMARY KEY,
mov_title CHAR(50),
mov_year INT,
mov_time INT,
mov_lang CHAR(50),
mov_dt_rel DATE,
mov_rel_country CHAR(5)
);

-- REVIEWER TABLE
CREATE TABLE Reviewer
(
rev_id INT PRIMARY KEY,
rev_name CHAR(30)
);

-- GENRES TABLE
CREATE TABLE Genres
(
gen_id INT PRIMARY KEY,
gen_title CHAR(20)
);

-- MOVIE_CAST TABLE
CREATE TABLE Movie_Cast
(
act_id INT,
mov_id INT,
role CHAR(30),
PRIMARY KEY(act_id,mov_id),
FOREIGN KEY (act_id) REFERENCES Actor(act_id),
FOREIGN KEY (mov_id) REFERENCES Movie(mov_id),
);

--MOVIE_DIRECTION
CREATE TABLE Movie_Direction
(
dir_id INT,
mov_id INT,
PRIMARY KEY (dir_id, mov_id),
FOREIGN KEY (dir_id) REFERENCES director(dir_id),
FOREIGN KEY (mov_id) REFERENCES movie(mov_id)
);

-- MOVIE_GENRES
CREATE TABLE Movie_Genres
(
mov_id INT,
gen_id INT,
PRIMARY KEY (mov_id, gen_id),
FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
FOREIGN KEY (gen_id) REFERENCES genres(gen_id)
);

-- RATING TABLE
CREATE TABLE Rating
(
mov_id INT,
rev_id INT,
rev_stars INT,
num_of_ratings INT,
PRIMARY KEY (mov_id, rev_id),
FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
FOREIGN KEY (rev_id) REFERENCES reviewer(rev_id)
);