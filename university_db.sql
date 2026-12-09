-- Tema 2 · kurso bazė university_db (MySQL 8.4)
-- Failą galima vykdyti pakartotinai: jis ištrina ir iš naujo sukuria university_db.
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE university_db;

CREATE TABLE students (
  student_id    INT PRIMARY KEY,
  first_name    VARCHAR(40)  NOT NULL,
  last_name     VARCHAR(60)  NOT NULL,
  city          VARCHAR(40)  NOT NULL,
  study_year    TINYINT      NOT NULL,
  average_grade DECIMAL(3,1) NOT NULL
);

CREATE TABLE courses (
  course_id   INT PRIMARY KEY,
  course_name VARCHAR(80)  NOT NULL,
  credits     TINYINT      NOT NULL
);

INSERT INTO students VALUES
  (1, 'Aistė',   'Kazlauskaitė',  'Kaunas',   1, 8.7),
  (2, 'Mantas',  'Petrauskas',    'Vilnius',  2, 7.4),
  (3, 'Ieva',    'Jankauskaitė',  'Kaunas',   3, 9.3),
  (4, 'Tomas',   'Vaitkus',       'Klaipėda', 2, 6.8),
  (5, 'Lukas',   'Žukauskas',     'Vilnius',  1, 8.7),
  (6, 'Emilija', 'Stankevičiūtė', 'Šiauliai', 2, 9.0);

INSERT INTO courses VALUES
  (101, 'Duomenų bazės',  6),
  (102, 'Java pagrindai', 6),
  (103, 'Python pradžia', 5);
