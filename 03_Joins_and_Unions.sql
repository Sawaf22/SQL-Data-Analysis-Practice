create database Joins;
use joins;


-- TABLE: MOVIES
-- =========================
create table movies (
movie_id int primary key,
title varchar(200),
budget int
);

-- TABLE: RATINGS
-- =========================
create table ratings (
user_id int,
movie_id int,
rating decimal(2,1)
);

-- TABLE: CREDITS
-- =========================
create table credits (
credit_id int primary key,
movie_id int,
person_name varchar(100),
role_type varchar(50),
character_name varchar(100),
department varchar(50),
gender varchar(20),
nationality varchar(50),
salary int,
credit_order int
);


insert into movies (movie_id, title, budget) values
(1, 'the shawshank redemption', 25000000),
(2, 'the godfather', 6000000),
(3, 'the dark knight', 185000000),
(4, 'pulp fiction', 8000000),
(5, 'forrest gump', 55000000),
(6, 'inception', 160000000),
(7, 'fight club', 63000000),
(8, 'the matrix', 63000000),
(9, 'goodfellas', 25000000),
(10, 'interstellar', 165000000),
(11, 'gladiator', 103000000),
(12, 'the lord of the rings: the fellowship of the ring', 93000000),
(13, 'the lord of the rings: the two towers', 94000000),
(14, 'the lord of the rings: the return of the king', 94000000),
(15, 'star wars: a new hope', 11000000),
(16, 'star wars: the empire strikes back', 18000000),
(17, 'star wars: return of the jedi', 32500000),
(18, 'the silence of the lambs', 19000000),
(19, 'saving private ryan', 70000000),
(20, 'jurassic park', 63000000),
(21, 'titanic', 200000000),
(22, 'avatar', 237000000),
(23, 'avengers: endgame', 356000000),
(24, 'avengers: infinity war', 325000000),
(25, 'iron man', 140000000),
(26, 'the avengers', 220000000),
(27, 'black panther', 200000000),
(28, 'joker', 55000000),
(29, 'parasite', 11400000),
(30, 'whiplash', 3300000),
(31, 'the social network', 40000000),
(32, 'dunkirk', 100000000),
(33, 'mad max: fury road', 150000000),
(34, 'braveheart', 72000000),
(35, 'the green mile', 60000000),
(36, 'se7en', 33000000),
(37, 'the lion king', 45000000),
(38, 'toy story', 30000000),
(39, 'finding nemo', 94000000),
(40, 'up', 175000000),
(41, 'coco', 175000000),
(42, 'inside out', 175000000),
(43, 'shrek', 60000000),
(44, 'the incredibles', 92000000),
(45, 'ratatouille', 150000000),
(46, 'the wolf of wall street', 100000000),
(47, 'django unchained', 100000000),
(48, 'the hateful eight', 44000000),
(49, 'once upon a time in hollywood', 90000000),
(50, 'casablanca', 870000),
(51, 'citizen kane', 839000),
(52, 'vertigo', 2470000),
(53, 'psycho', 806000),
(54, 'the shining', 19000000),
(55, 'apocalypse now', 31500000),
(56, 'alien', 11000000),
(57, 'aliens', 18500000),
(58, 'blade runner', 30000000),
(59, 'terminator 2: judgment day', 102000000),
(60, 'the terminator', 6400000),
(61, 'die hard', 28000000),
(62, 'leon: the professional', 16000000),
(63, 'the prestige', 40000000),
(64, 'memento', 9000000),
(65, 'the departed', 90000000),
(66, 'shutter island', 80000000),
(67, 'american beauty', 15000000),
(68, 'american psycho', 7000000),
(69, 'no country for old men', 25000000),
(70, 'there will be blood', 25000000),
(71, 'the revenant', 135000000),
(72, 'gravity', 100000000),
(73, 'birdman', 18000000),
(74, 'la la land', 30000000),
(75, 'a beautiful mind', 60000000),
(76, 'rocky', 1000000),
(77, 'creed', 35000000),
(78, 'the fighter', 25000000),
(79, 'heat', 60000000),
(80, 'scarface', 25000000),
(81, 'et the extra terrestrial', 10500000),
(82, 'back to the future', 19000000),
(83, 'the breakfast club', 1000000),
(84, 'ferris buellers day off', 6000000),
(85, 'indiana jones and the raiders of the lost ark', 18000000),
(86, 'the truman show', 60000000),
(87, 'the big lebowski', 15000000),
(88, 'no time to die', 250000000),
(89, 'skyfall', 200000000),
(90, 'casino royale', 150000000),
(91, 'the dark knight rises', 250000000),
(92, 'man of steel', 225000000),
(93, 'batman begins', 150000000),
(94, 'wonder woman', 149000000),
(95, 'justice league', 300000000),
(96, 'gladiator', 103000000),
(97, 'logans run', 9000000),
(98, 'heat (alternate listing)', 60000000),
(99, 'dunkirk (alternate listing)', 100000000),
(100, 'inception (alternate listing)', 160000000);

insert into credits values
(1, 1, 'frank darabont', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(2, 2, 'francis ford coppola', 'director', null, 'crew', 'male', 'usa', 6000000, 1),
(3, 3, 'christopher nolan', 'director', null, 'crew', 'male', 'uk', 20000000, 1),
(4, 3, 'christian bale', 'actor', 'batman', 'cast', 'male', 'uk', 15000000, 2),
(5, 4, 'quentin tarantino', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(6, 6, 'christopher nolan', 'director', null, 'crew', 'male', 'uk', 20000000, 1),
(7, 6, 'leonardo dicaprio', 'actor', 'dom cobb', 'cast', 'male', 'usa', 20000000, 2),
(8, 7, 'david fincher', 'director', null, 'crew', 'male', 'usa', 9000000, 1),
(9, 7, 'brad pitt', 'actor', 'tyler durden', 'cast', 'male', 'usa', 12000000, 2),
(10, 8, 'lana wachowski', 'director', null, 'crew', 'female', 'usa', 10000000, 1),
(11, 8, 'keanu reeves', 'actor', 'neo', 'cast', 'male', 'canada', 10000000, 2),
(12, 9, 'martin scorsese', 'director', null, 'crew', 'male', 'usa', 12000000, 1),
(13, 10, 'christopher nolan', 'director', null, 'crew', 'male', 'uk', 20000000, 1),
(14, 10, 'matthew mcconaughey', 'actor', 'cooper', 'cast', 'male', 'usa', 15000000, 2),
(15, 12, 'peter jackson', 'director', null, 'crew', 'male', 'new zealand', 15000000, 1),
(16, 12, 'elijah wood', 'actor', 'frodo', 'cast', 'male', 'usa', 5000000, 2),
(17, 15, 'george lucas', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(18, 15, 'harrison ford', 'actor', 'han solo', 'cast', 'male', 'usa', 10000000, 2),
(19, 18, 'jonathan demme', 'director', null, 'crew', 'male', 'usa', 4000000, 1),
(20, 19, 'steven spielberg', 'director', null, 'crew', 'male', 'usa', 20000000, 1),
(21, 21, 'james cameron', 'director', null, 'crew', 'male', 'canada', 20000000, 1),
(22, 21, 'kate winslet', 'actor', 'rose', 'cast', 'female', 'uk', 8000000, 2),
(23, 22, 'james cameron', 'director', null, 'crew', 'male', 'canada', 25000000, 1),
(24, 23, 'anthony russo', 'director', null, 'crew', 'male', 'usa', 10000000, 1),
(25, 24, 'joe russo', 'director', null, 'crew', 'male', 'usa', 10000000, 1),
(26, 25, 'jon favreau', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(27, 28, 'todd phillips', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(28, 28, 'joaquin phoenix', 'actor', 'arthur fleck', 'cast', 'male', 'usa', 10000000, 2),
(29, 29, 'bong joon ho', 'director', null, 'crew', 'male', 'south korea', 5000000, 1),
(30, 30, 'damien chazelle', 'director', null, 'crew', 'male', 'usa', 3000000, 1),
(31, 30, 'j.k. simmons', 'actor', 'fletcher', 'cast', 'male', 'usa', 2000000, 2),
(32, 31, 'david fincher', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(33, 32, 'christopher nolan', 'director', null, 'crew', 'male', 'uk', 15000000, 1),
(34, 33, 'george miller', 'director', null, 'crew', 'male', 'australia', 10000000, 1),
(35, 34, 'mel gibson', 'director', null, 'crew', 'male', 'australia', 5000000, 1),
(36, 35, 'frank darabont', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(37, 36, 'david fincher', 'director', null, 'crew', 'male', 'usa', 7000000, 1),
(38, 37, 'roger allers', 'director', null, 'crew', 'male', 'usa', 4000000, 1),
(39, 38, 'john lasseter', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(40, 39, 'andrew stanton', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(41, 40, 'pete docter', 'director', null, 'crew', 'male', 'usa', 6000000, 1),
(42, 41, 'lee unkrich', 'director', null, 'crew', 'male', 'usa', 6000000, 1),
(43, 42, 'pete docter', 'director', null, 'crew', 'male', 'usa', 6000000, 1),
(44, 43, 'andrew adamson', 'director', null, 'crew', 'male', 'canada', 3000000, 1),
(45, 44, 'brad bird', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(46, 45, 'brad bird', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(47, 46, 'martin scorsese', 'director', null, 'crew', 'male', 'usa', 12000000, 1),
(48, 47, 'quentin tarantino', 'director', null, 'crew', 'male', 'usa', 10000000, 1),
(49, 50, 'michael curtiz', 'director', null, 'crew', 'male', 'usa', 1000000, 1),
(50, 51, 'orson welles', 'director', null, 'crew', 'male', 'usa', 500000, 1),
(51, 52, 'alfred hitchcock', 'director', null, 'crew', 'male', 'uk', 2000000, 1),
(52, 53, 'alfred hitchcock', 'director', null, 'crew', 'male', 'uk', 2000000, 1),
(53, 54, 'stanley kubrick', 'director', null, 'crew', 'male', 'uk', 5000000, 1),
(54, 55, 'francis ford coppola', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(55, 56, 'ridley scott', 'director', null, 'crew', 'male', 'uk', 5000000, 1),
(56, 57, 'james cameron', 'director', null, 'crew', 'male', 'canada', 8000000, 1),
(57, 58, 'ridley scott', 'director', null, 'crew', 'male', 'uk', 8000000, 1),
(58, 59, 'james cameron', 'director', null, 'crew', 'male', 'canada', 15000000, 1),
(59, 60, 'james cameron', 'director', null, 'crew', 'male', 'canada', 2000000, 1),
(60, 61, 'john mctiernan', 'director', null, 'crew', 'male', 'usa', 5000000, 1),
(61, 62, 'luc besson', 'director', null, 'crew', 'male', 'france', 3000000, 1),
(62, 63, 'christopher nolan', 'director', null, 'crew', 'male', 'uk', 10000000, 1),
(63, 64, 'christopher nolan', 'director', null, 'crew', 'male', 'uk', 3000000, 1),
(64, 65, 'martin scorsese', 'director', null, 'crew', 'male', 'usa', 10000000, 1),
(65, 66, 'martin scorsese', 'director', null, 'crew', 'male', 'usa', 10000000, 1),
(66, 67, 'david fincher', 'director', null, 'crew', 'male', 'usa', 8000000, 1),
(67, 68, 'sam mendes', 'director', null, 'crew', 'male', 'uk', 5000000, 1),
(68, 69, 'mary harron', 'director', null, 'crew', 'female', 'canada', 3000000, 1),
(69, 70, 'joel coen', 'director', null, 'crew', 'male', 'usa', 8000000, 1);

insert into ratings (user_id, movie_id, rating) values
(155, 1, 4.2),(201, 1, 3.8),(1001, 1, 4.6),(2001, 1, 4.1),
(178, 2, 4.5),(1002, 2, 4.8),(2002, 2, 4.3),
(199, 3, 2.9),(1003, 3, 4.7),(2003, 3, 4.5),
(144, 4, 4.1),(1004, 4, 4.2),(2004, 4, 4.0),
(167, 5, 3.6),(1005, 5, 4.5),(2005, 5, 4.1),
(189, 6, 4.9),(1006, 6, 4.9),(2006, 6, 4.6),
(120, 7, 3.3),(1007, 7, 4.4),(2007, 7, 4.2),
(131, 8, 4.0),(1008, 8, 4.7),(2008, 8, 4.3),
(145, 9, 4.7),(1009, 9, 4.6),(2009, 9, 4.4),
(160, 10, 3.2),(1010, 10, 4.9),(2010, 10, 4.7),
(170, 11, 4.8),(1011, 11, 4.8),(2011, 11, 4.5),
(180, 12, 3.9),(1012, 12, 4.7),(2012, 12, 4.4),
(190, 13, 4.4),(1013, 13, 4.6),(2013, 13, 4.3),
(200, 14, 2.8),(1014, 14, 4.9),(2014, 14, 4.8),
(210, 15, 3.7),(1015, 15, 4.5),(2015, 15, 4.2),
(220, 16, 4.6),(1016, 16, 4.8),(2016, 16, 4.6),
(230, 17, 3.5),(1017, 17, 4.4),(2017, 17, 4.1),
(240, 18, 4.1),(1018, 18, 4.7),(2018, 18, 4.5),
(250, 19, 4.3),(1019, 19, 4.6),(2019, 19, 4.3),
(260, 20, 3.0),(1020, 20, 4.5),(2020, 20, 4.2),
(270, 21, 4.2),(1021, 21, 4.8),(2021, 21, 4.6),
(280, 22, 3.8),(1022, 22, 4.9),(2022, 22, 4.7),
(290, 23, 4.7),(1023, 23, 4.9),(2023, 23, 4.8),
(300, 24, 3.4),(1024, 24, 4.8),(2024, 24, 4.6),
(155, 25, 4.0),(1025, 25, 4.6),(2025, 25, 4.3),
(201, 26, 3.6),(1026, 26, 4.7),(2026, 26, 4.4),
(178, 27, 4.5),(1027, 27, 4.8),(2027, 27, 4.6),
(199, 28, 2.7),(1028, 28, 4.5),(2028, 28, 4.2),
(144, 29, 4.1),(1029, 29, 4.9),(2029, 29, 4.8),
(167, 30, 3.9),(1030, 30, 4.8),(2030, 30, 4.7),
(189, 31, 4.8),(1031, 31, 4.7),(2031, 31, 4.5),
(120, 32, 3.3),(1032, 32, 4.6),(2032, 32, 4.3),
(131, 33, 4.0),(1033, 33, 4.8),(2033, 33, 4.6),
(145, 34, 4.7),(1034, 34, 4.7),(2034, 34, 4.4),
(160, 35, 3.2),(1035, 35, 4.8),(2035, 35, 4.6),
(170, 36, 4.8),(1036, 36, 4.9),(2036, 36, 4.7),
(180, 37, 3.9),(1037, 37, 4.6),(2037, 37, 4.3),
(190, 38, 4.4),(1038, 38, 4.7),(2038, 38, 4.5),
(200, 39, 2.8),(1039, 39, 4.8),(2039, 39, 4.6),
(210, 40, 3.7),(1040, 40, 4.6),(2040, 40, 4.4),
(220, 41, 4.6),(1041, 41, 4.7),(2041, 41, 4.5),
(230, 42, 3.5),(1042, 42, 4.8),(2042, 42, 4.6),
(240, 43, 4.1),(1043, 43, 4.5),(2043, 43, 4.3),
(250, 44, 4.3),(1044, 44, 4.7),(2044, 44, 4.4),
(260, 45, 3.0),(1045, 45, 4.8),(2045, 45, 4.6),
(270, 46, 4.2),(1046, 46, 4.6),(2046, 46, 4.3),
(280, 47, 3.8),(1047, 47, 4.8),(2047, 47, 4.6),
(290, 48, 4.7),(1048, 48, 4.5),(2048, 48, 4.2),
(300, 49, 3.4),(1049, 49, 4.7),(2049, 49, 4.5),
(155, 50, 4.0),(1050, 50, 4.6),(2050, 50, 4.3),
(201, 51, 3.6),(1051, 51, 4.7),(2051, 51, 4.4),
(178, 52, 4.5),(1052, 52, 4.6),(2052, 52, 4.3),
(199, 53, 2.9),(1053, 53, 4.8),(2053, 53, 4.6),
(144, 54, 4.1),(1054, 54, 4.7),(2054, 54, 4.5),
(167, 55, 3.6),(1055, 55, 4.6),(2055, 55, 4.3),
(189, 56, 4.9),(1056, 56, 4.9),(2056, 56, 4.7),
(120, 57, 3.3),(1057, 57, 4.8),(2057, 57, 4.6),
(131, 58, 4.0),(1058, 58, 4.7),(2058, 58, 4.4),
(145, 59, 4.7),(1059, 59, 4.9),(2059, 59, 4.8),
(160, 60, 3.2),(1060, 60, 4.5),(2060, 60, 4.2),
(170, 61, 4.8),(1061, 61, 4.7),(2061, 61, 4.5),
(180, 62, 3.9),(1062, 62, 4.8),(2062, 62, 4.6),
(190, 63, 4.4),(1063, 63, 4.9),(2063, 63, 4.7),
(200, 64, 2.8),(1064, 64, 4.8),(2064, 64, 4.6),
(210, 65, 3.7),(1065, 65, 4.7),(2065, 65, 4.4),
(220, 66, 4.6),(1066, 66, 4.6),(2066, 66, 4.3),
(230, 67, 3.5),(1067, 67, 4.7),(2067, 67, 4.5),
(240, 68, 4.1),(1068, 68, 4.5),(2068, 68, 4.2),
(250, 69, 4.3),(1069, 69, 4.6),(2069, 69, 4.3),
(260, 70, 3.0),(1070, 70, 4.7),(2070, 70, 4.4),
(270, 71, 4.2),(1071, 71, 4.8),(2071, 71, 4.6),
(280, 72, 3.8),(1072, 72, 4.7),(2072, 72, 4.4),
(290, 73, 4.7),(1073, 73, 4.6),(2073, 73, 4.3),
(300, 74, 3.4),(1074, 74, 4.7),(2074, 74, 4.5),
(155, 75, 4.0),(1075, 75, 4.8),(2075, 75, 4.6),
(201, 76, 3.6),(1076, 76, 4.7),(2076, 76, 4.4),
(178, 77, 4.5),(1077, 77, 4.8),(2077, 77, 4.6),
(199, 78, 2.9),(1078, 78, 4.6),(2078, 78, 4.3),
(144, 79, 4.1),(1079, 79, 4.7),(2079, 79, 4.5),
(167, 80, 3.6),(1080, 80, 4.5),(2080, 80, 4.2),
(189, 81, 4.9),(1081, 81, 4.8),(2081, 81, 4.6),
(120, 82, 3.3),(1082, 82, 4.9),(2082, 82, 4.7),
(131, 83, 4.0),(1083, 83, 4.7),(2083, 83, 4.4),
(145, 84, 4.7),(1084, 84, 4.6),(2084, 84, 4.3),
(160, 85, 3.2),(1085, 85, 4.8),(2085, 85, 4.6),
(170, 86, 4.8),(1086, 86, 4.7),(2086, 86, 4.5),
(180, 87, 3.9),(1087, 87, 4.6),(2087, 87, 4.3),
(190, 88, 4.4),(1088, 88, 4.8),(2088, 88, 4.6),
(200, 89, 2.8),(1089, 89, 4.7),(2089, 89, 4.5),
(210, 90, 3.7),(1090, 90, 4.6),(2090, 90, 4.3),
(220, 91, 4.6),(1091, 91, 4.8),(2091, 91, 4.6),
(230, 92, 3.5),(1092, 92, 4.7),(2092, 92, 4.4),
(240, 93, 4.1),(1093, 93, 4.6),(2093, 93, 4.3),
(250, 94, 4.3),(1094, 94, 4.8),(2094, 94, 4.6),
(260, 95, 3.0),(1095, 95, 4.7),(2095, 95, 4.4),
(270, 96, 4.2),(1096, 96, 4.8),(2096, 96, 4.6),
(280, 97, 3.8),(1097, 97, 4.6),(2097, 97, 4.3),
(290, 98, 4.7),(1098, 98, 4.7),(2098, 98, 4.5),
(300, 99, 3.4),(1099, 99, 4.6),(2099, 99, 4.3),
(155, 100, 4.0),(1100, 100, 4.7),(2100, 100, 4.5);

--- 1
select * from movies;

--- 2
select DISTINCT movie_id from ratings;

--- 3
select  DISTINCT m.title , m.budget 
from movies m join ratings r 
on m.movie_id = r.movie_id;
--- 4 
select DISTINCT c.movie_id  , m.title , m.budget 
from movies m join credits c
on m.movie_id = c.movie_id;

--- 5
select m.movie_id , m.title , m.budget , r.rating from 
movies m left join ratings r 
on m.movie_id = r.movie_id
where r.rating is NULL;

--- 6
select m.title , avg(r.rating) as AVGMovRating from 
movies m left join ratings r     
on m.movie_id = r.movie_id
group by  m.title;


--- 7
select m.movie_id , r.movie_id 
from movies m full outer join ratings r 
on m.movie_id = r.movie_id;

--- 8 
select m.movie_id , r.movie_id 
from movies m full outer join ratings r 
on m.movie_id = r.movie_id
where m.movie_id is null OR r.movie_id is null;

--- 9
select movie_id from movies
union 
select  movie_id from ratings;

--- 10 
select movie_id from movies
union all
select  movie_id from ratings;

--- 11
select title as title_user , 'title' as source from  movies
union 
select cast( user_id as varchar(50)) , 'user_id' as source from ratings;

--- 12
select DISTINCT c.movie_id , r.rating
from credits c left join ratings r
on c.movie_id = r.movie_id
where r.rating is null;