PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS Voting;
DROP TABLE IF EXISTS Film_Participant;
DROP TABLE IF EXISTS Screening;
DROP TABLE IF EXISTS FilmBudget;
DROP TABLE IF EXISTS Participant;
DROP TABLE IF EXISTS Jury;
DROP TABLE IF EXISTS Award;
DROP TABLE IF EXISTS Film;
CREATE TABLE Film (
    film_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    director TEXT NOT NULL,
    duration INTEGER CHECK (duration > 0),
    country TEXT NOT NULL
);

CREATE TABLE Participant (
    participant_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    role TEXT NOT NULL,
    contact_info TEXT,
    manager_id INTEGER,
    FOREIGN KEY (manager_id) REFERENCES Participant(participant_id) ON DELETE SET NULL
);

CREATE TABLE Jury (
    jury_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    specialization TEXT NOT NULL
);

CREATE TABLE Award (
    award_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    description TEXT
);

CREATE TABLE Screening (
    screening_id INTEGER PRIMARY KEY AUTOINCREMENT,
    film_id INTEGER NOT NULL,
    date_time DATETIME NOT NULL,
    location TEXT NOT NULL,
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE
);

CREATE TABLE Film_Participant (
    film_id INTEGER NOT NULL,
    participant_id INTEGER NOT NULL,
    PRIMARY KEY (film_id, participant_id),
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE,
    FOREIGN KEY (participant_id) REFERENCES Participant(participant_id) ON DELETE CASCADE
);

CREATE TABLE Voting (
    film_id INTEGER NOT NULL,
    jury_id INTEGER NOT NULL,
    award_id INTEGER NOT NULL,
    score INTEGER CHECK (score BETWEEN 1 AND 10),
    PRIMARY KEY (film_id, jury_id, award_id),
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE,
    FOREIGN KEY (jury_id) REFERENCES Jury(jury_id) ON DELETE CASCADE,
    FOREIGN KEY (award_id) REFERENCES Award(award_id) ON DELETE CASCADE
);

CREATE TABLE FilmBudget (
    film_id INTEGER PRIMARY KEY,
    budget_amount INTEGER NOT NULL CHECK (budget_amount > 0),
    currency TEXT DEFAULT 'USD',
    marketing_budget INTEGER CHECK (marketing_budget >= 0),
    production_budget INTEGER CHECK (production_budget >= 0),
    post_production_budget INTEGER CHECK (post_production_budget >= 0),
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE
);

-- Заполнение данными таблицы Film
INSERT INTO Film (title, director, duration, country) VALUES
('The Sunset', 'Alice Brown', 120, 'USA'),
('Winter Dreams', 'John Green', 95, 'UK'),
('The Sunrise', 'Michael Bay', 110, 'USA'),
('Autumn Leaves', 'Sophia Lee', 88, 'France'),
('Summer Breeze', 'David Miller', 105, 'Canada'),
('Spring Awakening', 'Laura White', 92, 'Germany'),
('Midnight Stars', 'Robert Black', 115, 'Italy'),
('Ocean Mystery', 'James Cameron', 130, 'USA'),
('The Last Samurai', 'Edward Zwick', 145, 'Japan'),
('Paris at Night', 'Jean-Luc Godard', 90, 'France'),
('Berlin Walls', 'Florian Henkel', 110, 'Germany'),
('Rome Eternal', 'Paolo Sorrentino', 125, 'Italy'),
('Wild Canada', 'David Attenborough', 100, 'Canada'),
('Tokyo Story', 'Yasujirō Ozu', 135, 'Japan'),
('La Dolce Vita', 'Federico Fellini', 120, 'Italy'),
('Inception', 'Christopher Nolan', 148, 'USA'),
('Interstellar', 'Christopher Nolan', 169, 'USA'),
('The Dark Knight', 'Christopher Nolan', 152, 'USA'),
('Pulp Fiction', 'Quentin Tarantino', 154, 'USA'),
('Kill Bill: Vol. 1', 'Quentin Tarantino', 111, 'USA'),
('Once Upon a Time in Hollywood', 'Quentin Tarantino', 161, 'USA'),
('Spirited Away', 'Hayao Miyazaki', 125, 'Japan'),
('My Neighbor Totoro', 'Hayao Miyazaki', 86, 'Japan'),
('Princess Mononoke', 'Hayao Miyazaki', 134, 'Japan'),
('Jurassic Park', 'Steven Spielberg', 127, 'USA'),
('Schindler''s List', 'Steven Spielberg', 195, 'USA'),
('Unrated Movie', 'Unknown Director', 90, 'USA');

-- Заполнение данными таблицы Participant
INSERT INTO Participant (name, role, contact_info, manager_id) VALUES
('Emma Watson', 'Actor', 'emma@example.com', NULL),
('Christopher Nolan', 'Director', 'chris@example.com', NULL),
('Tom Hanks', 'Actor', 'tom@example.com', 1),
('Steven Spielberg', 'Director', 'steven@example.com', NULL),
('Meryl Streep', 'Actor', 'meryl@example.com', 1),
('Quentin Tarantino', 'Director', 'quentin@example.com', NULL),
('Leonardo DiCaprio', 'Actor', 'leo@example.com', 1),
('Brad Pitt', 'Actor', 'brad@example.com', 1),
('Natalie Portman', 'Actor', 'natalie@example.com', 1),
('Tim Burton', 'Director', 'tim@example.com', NULL),
('Hayao Miyazaki', 'Director', 'hayao@example.com', NULL),
('Scarlett Johansson', 'Actor', 'scarlett@example.com', 1);

-- Заполнение данными таблицы Jury
INSERT INTO Jury (name, specialization) VALUES
('Martin Scorsese', 'Director'),
('Cate Blanchett', 'Actor'),
('Alfred Hitchcock', 'Director'),
('Meryl Streep', 'Actor'),
('Stanley Kubrick', 'Director'),
('Ingrid Bergman', 'Actor'),
('Francis Ford Coppola', 'Director'),
('NotGradedJury', 'Actor');

-- Заполнение данными таблицы Award
INSERT INTO Award (name, description) VALUES
('Best Film', 'Award for the best film'),
('Best Director', 'Award for the best director'),
('Best Actor', 'Award for the best actor'),
('Best Screenplay', 'Award for the best screenplay'),
('Best Cinematography', 'Award for the best cinematography'),
('Audience Choice', 'Award chosen by the audience'),
('Lifetime Achievement', 'Award for lifetime contribution to cinema');

-- Заполнение данными таблицы Screening
INSERT INTO Screening (film_id, date_time, location) VALUES
(1, '2025-06-10 18:00:00', 'Hall A'),
(2, '2025-06-11 20:00:00', 'Hall B'),
(3, '2025-06-12 15:00:00', 'Hall C'),
(4, '2025-06-13 17:00:00', 'Hall A'),
(5, '2025-06-14 19:00:00', 'Hall B'),
(6, '2025-06-15 21:00:00', 'Hall C'),
(7, '2025-06-16 18:00:00', 'Hall A'),
(1, '2025-06-17 19:00:00', 'Hall A'),
(8, '2025-07-09 19:00:00', 'Hall L'),
(13, '2025-07-10 15:00:00', 'Hall M'),
(14, '2025-07-11 18:00:00', 'Hall N'),
(15, '2025-07-12 20:00:00', 'Hall O'),
(3, '2025-06-18 20:00:00', 'Hall B'),
(9, '2025-06-19 21:00:00', 'Hall C'),
(2, '2025-06-20 18:00:00', 'Hall D'),
(7, '2025-06-21 17:00:00', 'Hall E'),
(4, '2025-06-22 16:00:00', 'Hall F'),
(10, '2025-06-23 15:00:00', 'Hall G'),
(6, '2025-06-24 14:00:00', 'Hall H'),
(11, '2025-06-25 13:00:00', 'Hall I'),
(12, '2025-06-26 12:00:00', 'Hall J'),
(16, '2025-06-27 20:00:00', 'Hall A'),
(17, '2025-06-28 21:00:00', 'Hall B'),
(18, '2025-06-29 22:00:00', 'Hall C'),
(19, '2025-07-01 20:00:00', 'Hall D'),
(20, '2025-07-02 21:00:00', 'Hall E'),
(21, '2025-07-03 22:00:00', 'Hall F'),
(22, '2025-07-04 18:00:00', 'Hall G'),
(23, '2025-07-05 11:00:00', 'Hall H'),
(24, '2025-07-06 19:00:00', 'Hall I'),
(25, '2025-07-07 20:00:00', 'Hall J'),
(26, '2025-07-08 17:00:00', 'Hall K');

-- Заполнение данными таблицы Film_Participant
INSERT INTO Film_Participant (film_id, participant_id) VALUES
(1, 1), (1, 3), (2, 2), (2, 11), (3, 3), (4, 4), (4, 10), 
(5, 5), (5, 11), (6, 6), (7, 7),
(10, 10), (11, 11), (12, 12), (16, 2), (16, 7), (17, 2),
(17, 3), (18, 2), (18, 8), (19, 6), (19, 7), (20, 6), (20, 8),
(21, 6), (21, 9), (22, 11), (23, 11), (24, 11), (25, 4), (25, 3),
(26, 4), (26, 5), (8, 3), (8, 4), (9, 7), (9, 4), (13, 5), (13, 11),
(14, 12), (14, 11), (15, 9), (15, 10);

-- Заполнение данными таблицы Voting
INSERT INTO Voting (film_id, jury_id, award_id, score) VALUES
(1, 1, 2, 9), (2, 2, 2, 8),
(3, 3, 3, 7), (4, 4, 4, 9), (5, 5, 5, 8),
(6, 1, 1, 10), (7, 2, 2, 6), (3, 4, 5, 7),
(4, 5, 1, 8), (5, 1, 2, 9), (6, 2, 3, 7), (7, 3, 4, 8),
(16, 1, 1, 10), (16, 3, 2, 9),  (17, 2, 1, 9), (18, 4, 3, 8),
(19, 1, 1, 9), (19, 2, 2, 10), (20, 3, 3, 8), (20, 4, 4, 7),
(21, 5, 1, 9), (21, 6, 2, 9), (22, 2, 5, 10), (22, 4, 1, 9),
(23, 1, 6, 8), (23, 3, 2, 7), (24, 5, 3, 9), (24, 7, 4, 8),
(25, 1, 1, 8), (25, 3, 2, 9), (26, 2, 3, 10), (26, 4, 4, 10), 
(8, 1, 1, 8), (8, 2, 2, 7), (8, 3, 3, 8), (9, 4, 1, 9),
(9, 5, 2, 8), (9, 6, 3, 9), (10, 7, 1, 7), (10, 1, 2, 8), 
(10, 2, 3, 7), (11, 3, 1, 8), (11, 4, 2, 7), (11, 5, 3, 8), 
(12, 6, 1, 9), (12, 7, 2, 8), (12, 1, 3, 9), (13, 2, 1, 7), 
(13, 3, 2, 8), (13, 4, 3, 7), (14, 5, 1, 9), (14, 6, 2, 8), 
(14, 7, 3, 9), (15, 1, 1, 8), (15, 2, 2, 9), (15, 3, 3, 8);

-- Заполнение данными таблицы FilmBudget
INSERT INTO FilmBudget (film_id, budget_amount, currency, marketing_budget, production_budget, post_production_budget) VALUES
(1, 50000000, 'USD', 10000000, 35000000, 5000000),
(2, 25000000, 'GBP', 5000000, 18000000, 2000000),
(3, 65000000, 'USD', 15000000, 45000000, 5000000),
(4, 12000000, 'EUR', 3000000, 8000000, 1000000),
(5, 18000000, 'CAD', 4000000, 12000000, 2000000),
(6, 9000000, 'EUR', 2000000, 6000000, 1000000),
(7, 30000000, 'EUR', 7000000, 20000000, 3000000),
(8, 200000000, 'USD', 50000000, 130000000, 20000000),
(9, 140000000, 'USD', 30000000, 90000000, 20000000),
(10, 8000000, 'EUR', 2000000, 5000000, 1000000),
(11, 12000000, 'EUR', 3000000, 8000000, 1000000),
(12, 15000000, 'EUR', 4000000, 9000000, 2000000),
(13, 10000000, 'CAD', 2000000, 7000000, 1000000),
(14, 5000000, 'JPY', 1000000, 3500000, 500000),
(15, 6000000, 'EUR', 1500000, 4000000, 500000),
(16, 160000000, 'USD', 40000000, 100000000, 20000000),
(17, 165000000, 'USD', 45000000, 100000000, 20000000),
(18, 185000000, 'USD', 50000000, 115000000, 20000000),
(19, 8000000, 'USD', 2000000, 5000000, 1000000),
(20, 30000000, 'USD', 8000000, 19000000, 3000000),
(21, 90000000, 'USD', 20000000, 60000000, 10000000),
(22, 19000000, 'JPY', 5000000, 12000000, 2000000),
(23, 3500000, 'JPY', 800000, 2500000, 200000),
(24, 23000000, 'JPY', 6000000, 15000000, 2000000),
(25, 63000000, 'USD', 15000000, 45000000, 3000000),
(26, 22000000, 'USD', 5000000, 15000000, 2000000);

-- 1 Выбор всех фильмов с датой и временем их показа
SELECT f.title, s.date_time, s.location
FROM Film f
JOIN Screening s ON f.film_id = s.film_id;

-- 2 Участники, которые являются режиссерами
SELECT name, role
FROM Participant
WHERE role = 'Director';

-- 3 Фильмы, получившие награды
SELECT f.title, a.name AS award
FROM Film f
JOIN Voting v ON f.film_id = v.film_id
JOIN Award a ON v.award_id = a.award_id;

-- 4 Обновление контакта участника
UPDATE Participant
SET contact_info = 'new_email@example.com'
WHERE name = 'Emma Watson';
-- Проверка запроса
SELECT * FROM Participant;

-- 5 Удаление показа
DELETE FROM Screening
WHERE film_id = 1;
-- Проверка запроса
SELECT * FROM Screening;

-- 6 Средняя оценка фильмов
SELECT f.title, AVG(v.score) AS avg_score
FROM Film f
JOIN Voting v ON f.film_id = v.film_id
GROUP BY f.title;

-- 7 Фильмы с продолжительностью > 100 минут (по убыванию)
SELECT title, duration AS duration_over_100_minutes
FROM Film
WHERE duration > 100
ORDER BY duration DESC;

-- 8 Участники без руководителей
SELECT name
FROM Participant
WHERE manager_id IS NULL;

-- 9 Количество показов по странам
SELECT country, COUNT(*) AS screenings_count
FROM Film f
JOIN Screening s ON f.film_id = s.film_id
GROUP BY country;

-- 10 Жюри, которые не выставили оценки
SELECT j.name
FROM Jury j
LEFT JOIN Voting v ON j.jury_id = v.jury_id
WHERE v.jury_id IS NULL;

-- 11 Рейтинг фильмов по среднему баллу
SELECT DISTINCT
    f.title,
    ROUND(AVG(v.score) OVER (PARTITION BY f.film_id), 2) AS avg_score
FROM Film f
JOIN Voting v ON f.film_id = v.film_id
ORDER BY avg_score DESC;

-- 12 Ранжирование участников по количеству фильмов
SELECT p.name, COUNT(*) AS film_count,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS rank
FROM Participant p
JOIN Film_Participant fp ON p.participant_id = fp.participant_id
GROUP BY p.name;

-- 13 Сравнение продолжительности фильмов со средним значением
SELECT title, duration,
       AVG(duration) OVER () AS avg_duration,
       duration - AVG(duration) OVER () AS difference
FROM Film;

-- 14 Объединение результатов двух запросов в один список(без дубликатов)
SELECT title FROM Film WHERE country = 'USA'
UNION
SELECT title FROM Film WHERE country = 'France';

-- 15 Создание новой колонки с категориями длительности фильмов
SELECT title, duration,
       CASE WHEN duration > 120 THEN 'Long'
            WHEN duration > 90 THEN 'Medium'
            ELSE 'Short' END AS duration_category
FROM Film;

-- 16 Добавление нового столбца
-- Добавляет новую колонку release_year в таблицу Film
ALTER TABLE Film ADD COLUMN release_year INTEGER;

-- Пример обновления данных в новом столбце release_year
UPDATE Film SET release_year = 2020 WHERE film_id = 1;
UPDATE Film SET release_year = 2019 WHERE film_id = 2;
UPDATE Film SET release_year = 2021 WHERE film_id = 3;
UPDATE Film SET release_year = 2018 WHERE film_id = 4;
UPDATE Film SET release_year = 2022 WHERE film_id = 5;
--Проверка работы запроса
SELECT * FROM Film;

-- 17 Поиск режиссеров, снявших больше всего фильмов в базе 
-- и вывод средней продолжительности их фильмов (по убыванию)
SELECT director,
    COUNT(*) AS films_count,
    AVG(duration) AS avg_duration,
    GROUP_CONCAT(title, ', ') AS film_titles
FROM Film
GROUP BY director
HAVING COUNT(*) > 1
ORDER BY films_count DESC;

-- 18 Сравнение фильмов режиссера по продолжительности и оценкам (по возрастанию рейтинга)
SELECT title, duration,
    (SELECT AVG(score) FROM Voting WHERE film_id = f.film_id) AS avg_score,
    duration - (SELECT AVG(duration) FROM Film WHERE director = f.director) AS duration_diff,
    CASE 
        WHEN duration > (SELECT AVG(duration) FROM Film WHERE director = f.director) 
        THEN 'Longer than average'
        ELSE 'Shorter than average'
    END AS duration_comparison
FROM Film f
WHERE director = 'Christopher Nolan'
ORDER BY avg_score;

--19 Фильмы с их бюджетами (связь 1:1)
SELECT f.title, f.director, fb.budget_amount, fb.currency
FROM Film f
JOIN FilmBudget fb ON f.film_id = fb.film_id;

--20 Фильмы с продолжительностью > 120 минут из США
SELECT title FROM Film WHERE duration > 120
INTERSECT
SELECT title FROM Film WHERE country = 'USA';

--21 Фильмы из США без наград 
SELECT title FROM Film WHERE country = 'USA'
EXCEPT
SELECT f.title FROM Film f JOIN Voting v ON f.film_id = v.film_id;

--22 Все показы фильмов с их бюджетами
SELECT f.title, s.date_time, fb.budget_amount
FROM Film f
JOIN Screening s ON f.film_id = s.film_id
JOIN FilmBudget fb ON f.film_id = fb.film_id;

--23 Все участники и фильмы, в которых они участвовали
SELECT p.name, p.role, f.title, f.director
FROM Participant p
INNER JOIN Film_Participant fp ON p.participant_id = fp.participant_id
INNER JOIN Film f ON fp.film_id = f.film_id
ORDER BY p.name;

--24 Все фильмы с рейтингом 10 
SELECT title FROM Film 
WHERE film_id IN (SELECT film_id FROM Voting WHERE score = 10);

-- 25 Все фильмы с наградой, получившие оценку выше среднего
SELECT f.title, a.name AS award_name, v.score
FROM Film f
JOIN Voting v ON f.film_id = v.film_id
JOIN Award a ON v.award_id = a.award_id
WHERE v.score > (SELECT AVG(score) FROM Voting)
ORDER BY v.score DESC;

-- 26 Участники, работающие в фильмах, с бюджетом выше среднего
SELECT p.name, p.role, f.title, fb.budget_amount
FROM Participant p
JOIN Film_Participant fp ON p.participant_id = fp.participant_id
JOIN Film f ON fp.film_id = f.film_id
JOIN FilmBudget fb ON f.film_id = fb.film_id
WHERE fb.budget_amount > (SELECT AVG(budget_amount) FROM FilmBudget)
ORDER BY fb.budget_amount DESC;

-- 27 Актеры, участвовавшие в фильмах, которые показывали более одного раза
SELECT DISTINCT p.name, p.role
FROM Participant p
JOIN Film_Participant fp ON p.participant_id = fp.participant_id
WHERE fp.film_id IN (
    SELECT film_id
    FROM Screening
    GROUP BY film_id
    HAVING COUNT(*) > 1
)
AND p.role = 'Actor';

-- 28 Поиск всех подчиненных участников
WITH RECURSIVE TeamHierarchy AS (
    -- Базовый случай: участники без менеджера (руководители)
    SELECT participant_id, name, role, manager_id
    FROM Participant
    WHERE manager_id IS NULL
    
    UNION ALL
  
    -- Рекурсивный случай: подчиненные
    SELECT p.participant_id, p.name, p.role, p.manager_id
    FROM Participant p
    JOIN TeamHierarchy th ON p.manager_id = th.participant_id
)
SELECT * FROM TeamHierarchy;

-- 29 Ранжирование фильмов по бюджету в каждой стране и сравнение со средним бюджетом по стране
WITH BudgetConverted AS (
    SELECT
        f.title,
        f.country,
        CASE
            WHEN fb.currency = 'GBP' THEN fb.budget_amount * 1.25
            WHEN fb.currency = 'EUR' THEN fb.budget_amount * 1.10
            WHEN fb.currency = 'JPY' THEN fb.budget_amount / 100
            WHEN fb.currency = 'CAD' THEN fb.budget_amount * 0.75
            ELSE fb.budget_amount
        END AS budget_converted_usd
    FROM Film f
    JOIN FilmBudget fb ON f.film_id = fb.film_id
)
SELECT
    title,
    country,
    ROUND(budget_converted_usd, 2) AS budget_converted_usd,
    ROUND(AVG(budget_converted_usd) OVER (PARTITION BY country), 2) AS avg_budget_in_country,
    ROUND(budget_converted_usd - AVG(budget_converted_usd) OVER (PARTITION BY country), 2) AS difference_from_country_avg,
    RANK() OVER (PARTITION BY country ORDER BY budget_converted_usd DESC) AS budget_rank_in_country
FROM BudgetConverted
ORDER BY country, budget_rank_in_country;

