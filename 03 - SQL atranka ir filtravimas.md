# 03 - SQL atranka ir filtravimas

> Savarankiška mokymosi medžiaga pagal ankstesnes skaidres ir kurso SQL failą.

## 1. Pradžia

Pasirink kurso duomenų bazę. Visi tolesni pavyzdžiai naudoja originalų SQL failą.

``` sql
USE university_db;
```

## 2. SELECT \*

Žvaigždutė reiškia visus stulpelius. Gauname 6 studentų eilutes.

``` sql
SELECT * FROM students;
```

## 3. Pasirinkti stulpeliai

Galime rodyti tik reikalingas savybes. Rezultate bus vardas ir miestas.

``` sql
SELECT first_name, city FROM students;
```

## 4. WHERE

Filtruoja eilutes pagal sąlygą. Kaune gyvena Aistė ir Ieva.

``` sql
SELECT * FROM students WHERE city = 'Kaunas';
```

## 5. Skaičių palyginimas

Naudok \>, \<, \>=, \<=, = arba \<\>. Pažymį bent 9 turi Ieva ir Emilija.

``` sql
SELECT * FROM students WHERE average_grade >= 9;
```

## 6. AND

Abi sąlygos turi būti teisingos. Vilniuje ir pirmame kurse: Lukas.

``` sql
SELECT * FROM students WHERE city = 'Vilnius' AND study_year = 1;
```

## 7. OR

Pakanka vienos teisingos sąlygos. Kaunas arba Vilnius: 4 studentai.

``` sql
SELECT * FROM students WHERE city = 'Kaunas' OR city = 'Vilnius';
```

## 8. NOT

Apverčia sąlygą. Ne iš Kauno: 4 studentai.

``` sql
SELECT * FROM students WHERE NOT city = 'Kaunas';
```

## 9. IN

Patogus kelių reikšmių sąrašas. Lygiavertis kelioms OR sąlygoms.

``` sql
SELECT * FROM students WHERE city IN ('Kaunas', 'Vilnius');
```

## 10. BETWEEN

Intervalas įskaito abi ribas. Nuo 8 iki 9: Aistė, Lukas, Emilija.

``` sql
SELECT * FROM students WHERE average_grade BETWEEN 8 AND 9;
```

## 11. LIKE

\% atitinka bet kokį simbolių kiekį. Vardas, prasidedantis M: Mantas.

``` sql
SELECT * FROM students WHERE first_name LIKE 'M%';
```

## 12. DISTINCT

Pašalina pasikartojančias rezultato reikšmes. Šioje bazėje yra 4 skirtingi miestai.

``` sql
SELECT DISTINCT city FROM students;
```

## 13. ORDER BY ASC

Rikiuoja didėjimo tvarka. Mažiausias pažymys: Tomas, 6.8.

``` sql
SELECT * FROM students ORDER BY average_grade ASC;
```

## 14. ORDER BY DESC

Rikiuoja mažėjimo tvarka. Didžiausias pažymys: Ieva, 9.3.

``` sql
SELECT * FROM students ORDER BY average_grade DESC;
```

## 15. Keli rikiavimo kriterijai

Pirma rikiuojame pagal pažymį, tada pagal ID. Taip išsprendžiame vienodų pažymių eiliškumą.

``` sql
SELECT * FROM students ORDER BY average_grade DESC, student_id ASC;
```

## 16. LIMIT

Apriboja grąžinamų eilučių skaičių. Geriausi du: Ieva ir Emilija.

``` sql
SELECT * FROM students ORDER BY average_grade DESC LIMIT 2;
```

## 17. Užklausos tvarka

SELECT nurodo stulpelius, FROM -- lentelę. WHERE filtruoja, ORDER BY rikiuoja, LIMIT riboja.

``` sql
SELECT first_name FROM students WHERE study_year = 2 ORDER BY average_grade DESC LIMIT 1;
```

## 18. Praktika A

1.  Rask visus antro kurso studentus.
2.  Rodyk tik kursų pavadinimus.
3.  Rask kursus, turinčius 6 kreditus.

``` text
Pabandyk savarankiškai prieš kitą skaidrę.
```

## 19. Praktika A -- atsakymai

1.  Mantas, Tomas, Emilija.
2.  Trys kursų pavadinimai.
3.  Duomenų bazės ir Java pagrindai.

``` sql
SELECT * FROM students WHERE study_year = 2;
SELECT course_name FROM courses;
SELECT * FROM courses WHERE credits = 6;
```

## 20. Praktika B -- užduotis ir atsakymas

Rask geriausią studentą iš Kauno. Atsakymas: Ieva, 9.3. Pakeisk miestą į Vilnius ir pakartok.

``` sql
SELECT * FROM students WHERE city = 'Kaunas' ORDER BY average_grade DESC LIMIT 1;
```


[[00 - Turinys|← Turinys]]
