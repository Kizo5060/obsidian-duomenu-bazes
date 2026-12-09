# 01 - Duomenų bazių pagrindai

> Savarankiška mokymosi medžiaga pagal ankstesnes skaidres ir kurso SQL failą.

## 1. Kam reikalinga duomenų bazė

Duomenų bazė saugo struktūrizuotą informaciją. Pavyzdys: studentai, jų miestai ir pažymiai.

``` text
Duomenys → lentelės → užklausos
```

## 2. DBVS ir klientas

MySQL Server valdo duomenis ir vykdo SQL. Workbench yra klientas, kuriuo siunčiame užklausas.

``` text
Workbench → MySQL Server → university_db
```

## 3. Lentelė

Lentelė aprašo vienos rūšies objektus. Students saugo studentus, courses -- kursus.

``` text
students: 6 eilutės
courses: 3 eilutės
```

## 4. Eilutė ir stulpelis

Eilutė -- vienas įrašas. Stulpelis -- viena įrašo savybė.

``` text
student_id | first_name | city
```

## 5. Schema

Schema MySQL aplinkoje yra duomenų bazės sinonimas. Joje yra lentelės ir kiti objektai.

``` sql
SHOW DATABASES;
```

## 6. SQL kalba

SQL leidžia kurti struktūrą, įrašyti ir skaityti duomenis. SELECT skaito, INSERT įrašo.

``` sql
SELECT * FROM students;
```

## 7. INT ir TINYINT

INT saugo sveikuosius skaičius. TINYINT tinka mažiems sveikiesiems skaičiams.

``` text
student_id INT
study_year TINYINT
```

## 8. VARCHAR

Kintamo ilgio tekstas. VARCHAR(40) leidžia iki 40 simbolių.

``` text
first_name VARCHAR(40)
```

## 9. DECIMAL

Tikslus dešimtainis skaičius. DECIMAL(3,1) turi 3 skaitmenis, iš jų 1 po kablelio.

``` text
average_grade DECIMAL(3,1)
```

## 10. PRIMARY KEY

Pirminis raktas unikaliai identifikuoja eilutę. Negalima turėti dviejų vienodų student_id.

``` text
student_id INT PRIMARY KEY
```

## 11. NOT NULL

Reikšmė privalo būti pateikta. NULL reiškia nežinomą arba nepateiktą reikšmę.

``` text
city VARCHAR(40) NOT NULL
```

## 12. Ryšiai

Išorinis raktas gali susieti lenteles. Kurso faile students ir courses dar neturi tarpusavio ryšio.

``` text
students     courses
(atskiros lentelės)
```

## 13. CREATE ir INSERT

CREATE TABLE sukuria struktūrą. INSERT INTO prideda eilutes.

``` sql
CREATE TABLE demo (id INT PRIMARY KEY);
INSERT INTO demo VALUES (1);
```

## 14. Pasitikrink

1.  Kuo skiriasi serveris ir klientas?
2.  Koks studentų pirminis raktas?
3.  Koks pažymio tipas?

``` text
Atsakymus rasi kitoje skaidrėje.
```

## 15. Atsakymai

1.  Serveris vykdo SQL, klientas siunčia SQL.
2.  student_id.
3.  DECIMAL(3,1).

``` text
Toliau: darbo aplinka.
```


[[00 - Turinys|← Turinys]]

[[02 - Docker ir MySQL|Kita tema →]]
