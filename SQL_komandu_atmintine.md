# SQL komandų atmintinė

MySQL 8.4 · TECHIN

Pirmos trys temos – dabartinei pamokai, kitos – ateičiai.

## 1. Duomenų atrinkimas

| Komanda    | Reikšmė                  |
|------------|--------------------------|
| `SELECT`   | Ką norime gauti          |
| `*`        | Visus stulpelius         |
| `FROM`     | Iš kurios lentelės       |
| `WHERE`    | Pagal kokią sąlygą       |
| `ORDER BY` | Pagal ką rikiuoti        |
| `DESC`     | Mažėjančia tvarka        |
| `ASC`      | Didėjančia tvarka        |
| `DISTINCT` | Be pasikartojimų         |
| `LIMIT`    | Kiek rezultatų parodyti  |
| `OFFSET`   | Kiek rezultatų praleisti |
| `AS`       | Laikinas pavadinimas     |

## 2. Filtravimas ir sąlygos

| Komanda       | Reikšmė                          |
|---------------|----------------------------------|
| `AND`         | Abi sąlygos turi tikti           |
| `OR`          | Bent viena sąlyga turi tikti     |
| `NOT`         | Paneigia sąlygą                  |
| `BETWEEN`     | Tarp dviejų ribų imtinai         |
| `IN`          | Reikšmė iš sąrašo                |
| `NOT IN`      | Reikšmė nepriklauso sąrašui      |
| `LIKE`        | Teksto šablonas                  |
| `NOT LIKE`    | Neatitinka šablono               |
| `IS NULL`     | Reikšmės nėra                    |
| `IS NOT NULL` | Reikšmė nėra NULL                |
| `%`           | Bet koks simbolių kiekis su LIKE |
| `_`           | Vienas simbolis su LIKE          |

## 3. Palyginimo operatoriai

| Komanda | Reikšmė           |
|---------|-------------------|
| `=`     | Lygu              |
| `!=`    | Nelygu            |
| `<>`    | Nelygu            |
| `>`     | Daugiau           |
| `<`     | Mažiau            |
| `>=`    | Daugiau arba lygu |
| `<=`    | Mažiau arba lygu  |

## 4. Skaičiavimo funkcijos

| Komanda    | Reikšmė            |
|------------|--------------------|
| `COUNT()`  | Suskaičiuoja       |
| `SUM()`    | Susumuoja          |
| `AVG()`    | Vidurkis           |
| `MIN()`    | Mažiausia reikšmė  |
| `MAX()`    | Didžiausia reikšmė |
| `ROUND()`  | Suapvalina         |
| `GROUP BY` | Sugrupuoja         |
| `HAVING`   | Filtruoja grupes   |

## 5. Duomenų keitimas

| Komanda          | Reikšmė                       |
|------------------|-------------------------------|
| `INSERT INTO`    | Prideda įrašus                |
| `VALUES`         | Įrašomos reikšmės             |
| `UPDATE`         | Atnaujina įrašus              |
| `SET`            | Nustato reikšmę               |
| `DELETE`         | Ištrina įrašus                |
| `TRUNCATE TABLE` | Ištrina visus lentelės įrašus |

## 6. Duomenų bazės valdymas

| Komanda           | Reikšmė                   |
|-------------------|---------------------------|
| `CREATE DATABASE` | Sukuria bazę              |
| `CREATE TABLE`    | Sukuria lentelę           |
| `ALTER TABLE`     | Keičia struktūrą          |
| `DROP TABLE`      | Ištrina lentelę           |
| `DROP DATABASE`   | Ištrina bazę              |
| `SHOW DATABASES`  | Parodo bazes              |
| `SHOW TABLES`     | Parodo lenteles           |
| `USE`             | Pasirenka bazę            |
| `DESCRIBE`        | Parodo lentelės struktūrą |

## 7. Lentelių sujungimas

| Komanda      | Reikšmė                            |
|--------------|------------------------------------|
| `JOIN`       | Sujungia lenteles                  |
| `INNER JOIN` | Tik sutampantys įrašai             |
| `LEFT JOIN`  | Visi kairės lentelės įrašai        |
| `RIGHT JOIN` | Visi dešinės lentelės įrašai       |
| `ON`         | Sujungimo sąlyga                   |
| `UNION`      | Sujungia rezultatus be dublikatų   |
| `UNION ALL`  | Sujungia rezultatus su dublikatais |

## Praktiniai pavyzdžiai

``` sql
SELECT * FROM university_db.students;

SELECT first_name, last_name FROM university_db.students;

SELECT * FROM university_db.students WHERE city = 'Kaunas';

SELECT first_name, average_grade
FROM university_db.students
WHERE city = 'Kaunas' AND average_grade >= 8
ORDER BY average_grade DESC
LIMIT 5;

SELECT DISTINCT city FROM university_db.students;
```

**Atsargiai:** UPDATE ir DELETE be WHERE gali pakeisti arba ištrinti
visus įrašus. DROP ir TRUNCATE yra naikinančios komandos.
