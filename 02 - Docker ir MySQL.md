# 02 - Docker ir MySQL

> Savarankiška mokymosi medžiaga pagal ankstesnes skaidres ir kurso SQL failą.

## 1. Darbo aplinka

Dėstytojas naudoja MySQL 8.4 Docker konteineryje. Workbench lieka atskira programa.

``` text
Workbench → localhost:3306 → Docker MySQL
```

## 2. Docker atvaizdas

Atvaizdas yra paruoštas programos paketas. MySQL versiją nurodo žyma 8.4.

``` text
mysql:8.4
```

## 3. Konteineris

Konteineris yra paleistas atvaizdo egzempliorius. Kurso konteinerio vardas db26-mysql.

``` powershell
docker ps
```

## 4. Volume

Tomas saugo duomenis nepriklausomai nuo konteinerio. Ištrynus tomą duomenys gali dingti.

``` text
db26-mysql-data:/var/lib/mysql
```

## 5. Prievadas

3306 yra įprastas MySQL prievadas. 127.0.0.1 apriboja prieigą vietiniam kompiuteriui.

``` text
127.0.0.1:3306:3306
```

## 6. WSL 2 patikra

Windows Docker Desktop reikia veikiančios virtualizacijos. Tavo atveju trūko vmcompute ir hns tarnybų.

``` powershell
wsl --status
sc.exe query vmcompute
sc.exe query hns
```

## 7. Docker patikra

Pirmiausia paleisk Docker Desktop. Serverio dalis turi atsakyti į docker info.

``` powershell
docker info
```

## 8. Vietinio MySQL konfliktas

Jei Windows MySQL2610 užima 3306, Docker negalės jo naudoti. Sustabdyk vietinę tarnybą tik jei ji nereikalinga.

``` powershell
Get-Service MySQL2610
Stop-Service MySQL2610
```

## 9. Paleidžiame MySQL

Naudok kurso konteinerio vardą ir tomą. Vietoje SLAPTAZODIS įrašyk mokymams skirtą slaptažodį.

``` powershell
docker run --name db26-mysql -e MYSQL_ROOT_PASSWORD=SLAPTAZODIS -p 127.0.0.1:3306:3306 -v db26-mysql-data:/var/lib/mysql -d mysql:8.4
```

## 10. Ar serveris pasiruošęs?

docker ps turi rodyti Up. Žurnale ieškok ready for connections ir port 3306.

``` powershell
docker ps
docker logs db26-mysql
```

## 11. Workbench prisijungimas

Home → Database Connections → +. Įvesk root slaptažodį, kurį nurodei paleisdamas konteinerį.

``` text
Host: localhost
Port: 3306
User: root
Default Schema: tuščia
```

## 12. SQL failo atidarymas

Atidaryk university_db.sql ir vykdyk visą skriptą. Dėmesio: jis ištrina esamą university_db ir sukuria iš naujo.

``` sql
DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db;
```

**Dėmesio:** originalus failas ištrina ir iš naujo sukuria `university_db`. Nevykdyk jo, jei nori išsaugoti savo pakeitimus.

## 13. Patikriname lenteles

Atnaujink Schemas sąrašą. Patikrink, ar yra 6 studentai ir 3 kursai.

``` sql
USE university_db;
SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM courses;
```

## 14. Kitas paleidimas

Nekurk naujo konteinerio kiekvieną kartą. Paleisk jau sukurtą konteinerį.

``` powershell
docker stop db26-mysql
docker start db26-mysql
```

## 15. Kontrolinis sąrašas

Docker veikia, konteineris Up, Workbench Connected. Jei WSL vis dar neveikia, pirmiausia taisyk Windows aplinką.

``` sql
SHOW TABLES;
-- courses, students
```


[[00 - Turinys|← Turinys]]

[[03 - SQL atranka ir filtravimas|Kita tema →]]
