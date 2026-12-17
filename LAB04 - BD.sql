#Zadanie1
show databases;

use infs_gasinskik;
show tables;

create table pracownik (
id_pracownika int auto_increment primary key,
imie varchar(40) not null,
nazwisko varchar (60) not null,
data_urodzenia date not null
);

insert into pracownik (imie,nazwisko,data_urodzenia)
values ('Bartosz','Szczerba','2000-10-10');
 
update pracownik set data_urodzenia='2019-10-19' where 
 id_pracownika=3;
 
 select * from pracownik;
#Zadanie2
create table zadanie(
id_zadania int auto_increment primary key,
nazwa_zadania varchar(150) not null,
piorytet ENUM('normalny', 'wysoki', 'niski'),
opis text,
pracownik INT REFERENCES pracownik(id_pracownika) ON DELETE SET NULL
);

alter table zadanie alter column piorytet set default 'normalny';
insert into zadanie (nazwa_zadania,piorytet,opis,pracownik)
values ('Obcinanie','wysoki','Nic',1),
('Fajrant','normalny','sd',2),
('Sadzenie','niski','Bambarylo',3);

 select * from zadanie;
 #Zadanie3
 create table projekt(
id_projektu int auto_increment primary key,
nazwa_projektu varchar(150) ,
data_rozpoczecia date,
data_zakonczenia date null
);
ALTER TABLE projekt
ADD menadzer_projektu INT REFERENCES pracownik(id_pracownika);

select * from projekt;

INSERT INTO projekt (nazwa_projektu, data_rozpoczecia, data_zakonczenia, menadzer_projektu)
VALUES 
('System CRM', '2026-01-15', NULL, 1),
('Aplikacja Mobilna', '2026-02-01', '2026-06-30', 2);

ALTER TABLE zadanie
ADD projekt INT REFERENCES projekt(id_projektu) ON DELETE CASCADE;


UPDATE zadanie 
SET projekt = 1 
WHERE id_zadania IN (1, 2);


UPDATE zadanie 
SET projekt = 2 
WHERE id_zadania = 3;
#Zadanie4
create table sprint(
id_sprintu int primary key auto_increment,
numer_sprintu int unsigned,
data_rozpoczecia date,
data_zakonczenia date
);

alter table zadanie add sprint int null, add foreign key(sprint) 
references sprint(id_sprintu) on delete set null;

INSERT INTO sprint (numer_sprintu, data_rozpoczecia, data_zakonczenia)
VALUES (1, '2026-11-01', '2026-11-14');

UPDATE zadanie
SET sprint = 1
WHERE id_zadania IN (1, 2);

#Zadanie5

create table status (
id_statusu int primary key auto_increment,
nazwa_statusu varchar(20)
);

INSERT INTO status (nazwa_statusu)
VALUES ('Zajęty'),
('Szybki'),
('Wolny');
select * from zadanie;

create table zadanie_has_status (
id_zdarzenia int primary key auto_increment,
id_zadania int,
id_statusu int,
data_zdarzenia timestamp default current_timestamp,
foreign key (id_zadania) references zadanie(id_zadania),
foreign key (id_statusu) references status(id_statusu)
);

INSERT INTO zadanie_has_status (id_zadania, id_statusu)
VALUES 
(10, 1),
(11, 2),
(12, 3);

DELETE FROM projekt 
WHERE id_projektu = 1;

drop table sprint;
-- ALTER TABLE zadanie DROP FOREIGN KEY zadanie_ibfk_1;pracownikpracownik


-- LAB04 --
-- Zad.1
select * from projekt;
SHOW CREATE TABLE zadanie;
alter table pracownik drop PRIMARY KEY;
ALTER TABLE pracownik
MODIFY id_pracownika INT NOT NULL;

SHOW CREATE TABLE zadanie;
SHOW CREATE TABLE projekt;
SHOW CREATE TABLE pracownik;

ALTER TABLE projekt
DROP FOREIGN KEY fk_menadzer_projektu;

ALTER TABLE pracownik
MODIFY id_pracownika INT NOT NULL;

ALTER TABLE pracownik
DROP PRIMARY KEY;

ALTER TABLE pracownik
ADD PRIMARY KEY (id_pracownika);

ALTER TABLE pracownik
MODIFY id_pracownika INT NOT NULL AUTO_INCREMENT;

ALTER TABLE zadanie
ADD CONSTRAINT fk_zadanie_pracownik
FOREIGN KEY (pracownik)
REFERENCES pracownik(id_pracownika)
ON DELETE SET NULL;

ALTER TABLE projekt
ADD CONSTRAINT fk_menadzer_projektu
FOREIGN KEY (menadzer_projektu)
REFERENCES pracownik(id_pracownika);
-- Zad.2
-- 1. 
ALTER TABLE zadanie
ADD godziny_szacowane INT DEFAULT 8;

-- 2.
UPDATE zadanie SET godziny_szacowane = 4 WHERE id_zadania = 1;
UPDATE zadanie SET godziny_szacowane = 12 WHERE id_zadania = 2;
UPDATE zadanie SET godziny_szacowane = 16 WHERE id_zadania = 3;

-- 3.
ALTER TABLE zadanie
ALTER COLUMN godziny_szacowane SET DEFAULT 6;

-- 4.
INSERT INTO zadanie (nazwa_zadania, piorytet, opis)
VALUES ('Nowe zadanie', 'normalny', 'Test wartości domyślnej');


SELECT * FROM zadanie;


DELETE FROM zadanie
WHERE nazwa_zadania = 'Nowe zadanie';

-- Zad.3
-- 1. 
ALTER TABLE projekt
ADD opis_kratki VARCHAR(50) NULL;

-- 2. 
ALTER TABLE projekt
MODIFY opis_kratki VARCHAR(200) NULL;

-- 3. 
UPDATE projekt
SET opis_kratki = 'MVP'
WHERE id_projektu = 1;

UPDATE projekt
SET opis_kratki = 'Pilne wdrożenie'
WHERE id_projektu = 2;


SELECT * FROM projekt;

-- 4. 
ALTER TABLE projekt
DROP COLUMN opis_kratki;

-- Zad.4
show create table zadanie;
-- 1. 
ALTER TABLE zadanie
DROP FOREIGN KEY fk_zadanie_projekt;

-- 2. 
ALTER TABLE zadanie
ADD CONSTRAINT fk_zadanie_projekt
FOREIGN KEY (projekt)
REFERENCES projekt(id_projektu)
ON DELETE SET NULL;

-- 3. 
DELETE FROM projekt
WHERE id_projektu = 2;

-- 4. 
SELECT * FROM zadanie;

-- LAB 06

-- Zad.1

select count(pensja),AVG(pensja) from EMPLOYEE; 

SELECT JOB_POSITION_ID, 
       AVG(pensja) AS srednia_pensja, 
       COUNT(*) AS liczba_pracownikow
FROM EMPLOYEE
GROUP BY JOB_POSITION_ID;

SELECT DEPARTMENT_ID, 
       AVG(YEAR(CURDATE()) - YEAR(BIRTH_DATE)) AS sredni_wiek
FROM EMPLOYEE
WHERE DEPARTMENT_ID IS NOT NULL
GROUP BY DEPARTMENT_ID;

-- zad 2
SELECT DEPARTMENT_ID,
       SUM(pensja) AS laczna_pensja
FROM EMPLOYEE
GROUP BY DEPARTMENT_ID
ORDER BY laczna_pensja DESC;

SELECT JOB_POSITION_ID,
       AVG(pensja) AS srednia_pensja
FROM EMPLOYEE
GROUP BY JOB_POSITION_ID
HAVING COUNT(*) >= 3 AND AVG(pensja) > 3000;

SELECT DEPARTMENT_ID,
       COUNT(DISTINCT pensja) AS liczba_roznych_pensji
FROM EMPLOYEE
GROUP BY DEPARTMENT_ID
HAVING COUNT(*) > 4
ORDER BY liczba_roznych_pensji ASC;

-- zad 3
CREATE TABLE infs_gasinskik.DEPARTMENT AS
SELECT * FROM company_2025.DEPARTMENT;

CREATE TABLE infs_gasinskik.JOB_POSITION AS
SELECT * FROM company_2025.JOB_POSITION;

SELECT d.DEPARTMENT_NAME,
       COUNT(e.EMPLOYEE_NAME) AS liczba_pracownikow
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
GROUP BY d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

SELECT d.DEPARTMENT_NAME,
       GROUP_CONCAT(CONCAT(e.FIRST_NAME, ' ', e.LAST_NAME) SEPARATOR ', ') AS pracownicy
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
GROUP BY d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

-- zad 4
SELECT e.LAST_NAME,
       jp.POSITION_NAME
FROM EMPLOYEE e
NATURAL JOIN JOB_POSITION jp
WHERE YEAR(e.BIRTH_DATE) BETWEEN 1990 AND 1999;

SELECT e.FIRST_NAME,
       e.LAST_NAME
FROM EMPLOYEE e
JOIN JOB_POSITION jp ON e.JOB_POSITION_ID = jp.JOB_POSITION_ID
WHERE jp.POSITION_NAME = 'Magazynier'
ORDER BY e.BIRTH_DATE DESC
LIMIT 5;

SELECT CONCAT(c1.SHORT_NAME, ' - ', c2.SHORT_NAME) AS para_klientow
FROM CLIENT c1
JOIN CLIENT c2 ON c2.CLIENT_ID = c1.CLIENT_ID + 5;

-- zad 5
SELECT jp.POSITION_NAME,
       AVG(e.pensja) AS srednie_zarobki
FROM EMPLOYEE e
JOIN JOB_POSITION jp ON e.JOB_POSITION_ID = jp.JOB_POSITION_ID
JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
WHERE d.DEPARTMENT_NAME NOT IN ('IT', 'HR')
GROUP BY jp.JOB_POSITION_ID, jp.POSITION_NAME
HAVING COUNT(*) > 3;

SELECT jp.POSITION_NAME,
       e.FIRST_NAME,
       e.LAST_NAME,
       e.BIRTH_DATE,
       d.DEPARTMENT_NAME,
       CASE
           WHEN e.BIRTH_DATE = (SELECT MAX(e2.BIRTH_DATE) FROM EMPLOYEE e2 WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID)
                AND e.BIRTH_DATE = (SELECT MIN(e2.BIRTH_DATE) FROM EMPLOYEE e2 WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID)
                THEN 'Jedyny pracownik (najmłodszy i najstarszy)'
           WHEN e.BIRTH_DATE = (SELECT MAX(e2.BIRTH_DATE) FROM EMPLOYEE e2 WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID)
                THEN 'Najmłodszy'
           ELSE 'Najstarszy'
       END AS status_wieku
FROM EMPLOYEE e
JOIN JOB_POSITION jp ON e.JOB_POSITION_ID = jp.JOB_POSITION_ID
JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
WHERE e.BIRTH_DATE = (SELECT MAX(e2.BIRTH_DATE) FROM EMPLOYEE e2 WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID)
   OR e.BIRTH_DATE = (SELECT MIN(e2.BIRTH_DATE) FROM EMPLOYEE e2 WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID)
ORDER BY jp.POSITION_NAME, e.BIRTH_DATE DESC;

-- LAB 07
-- Zad.1
select * from infs_gasinskik.ORDER;

SELECT c.* FROM CLIENT c left join infs_gasinskik.ORDER o ON o.client_id=c.client_id where o.ORDER_ID is NULL;

SELECT *
FROM CLIENT
WHERE CLIENT_ID NOT IN (
    SELECT DISTINCT CLIENT_ID 
    FROM infs_gasinskik.ORDER 
    WHERE CLIENT_ID IS NOT NULL
);

SELECT u.UNIT_NAME
FROM INVENTORY i
RIGHT JOIN UNIT_OF_MEASUREMENT u ON i.UNIT_ID = u.UNIT_ID
WHERE i.UNIT_ID IS NULL;

SELECT 
    p.PRODUCT_NAME,
    AVG(op.SELL_PRICE - p.PURCHASE_PRICE) AS SREDNIA_ROZNICA
FROM PRODUCT p
JOIN ORDER_POSITION op ON p.PRODUCT_ID = op.PRODUCT_ID
GROUP BY p.PRODUCT_ID, p.PRODUCT_NAME
ORDER BY SREDNIA_ROZNICA DESC;

-- Zad.2

SELECT DISTINCT d.DEPARTMENT_NAME
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.Department_ID = e.DEPARTMENT_ID
JOIN `ORDER` o ON e.DEPARTMENT_ID = o.EMPLOYEE_ID;

SELECT 
    d.DEPARTMENT_NAME,
    SUM(op.AMOUNT * op.SELL_PRICE) AS LACZNA_WARTOSC
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
JOIN `ORDER` o ON e.DEPARTMENT_ID = o.EMPLOYEE_ID
JOIN ORDER_POSITION op ON o.ORDER_ID = op.ORDER_ID
GROUP BY d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

SELECT 
    d.DEPARTMENT_NAME,
    os.STATUS_NAME,
    SUM(op.AMOUNT * op.SELL_PRICE) AS LACZNA_WARTOSC
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
JOIN `ORDER` o ON e.EMPLOYEE_NAME = o.EMPLOYEE_ID
JOIN ORDER_STATUS os ON o.ORDER_ID = os.STATUS_ID
JOIN ORDER_POSITION op ON o.ORDER_ID = op.ORDER_ID
GROUP BY d.DEPARTMENT_ID, d.DEPARTMENT_NAME, os.STATUS_ID, os.STATUS_NAME;

-- Zad.3

SELECT CONCAT(PRODUCT_NAME, ' (', DESCRIPTION, ')') AS PELNA_NAZWA
FROM PRODUCT;

SELECT 
    d.DEPARTMENT_NAME,
    GROUP_CONCAT(CONCAT(e.FIRST_NAME, ' ', e.LAST_NAME) SEPARATOR ', ') AS PRACOWNICY
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
GROUP BY d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

SELECT 
    c.CATEGORY_NAME,
    GROUP_CONCAT(p.PRODUCT_NAME SEPARATOR ', ') AS NIESPRZEDANE_PRODUKTY
FROM CATEGORY c
JOIN PRODUCT p ON c.CATEGORY_ID = p.CATEGORY_ID
LEFT JOIN ORDER_POSITION op ON p.PRODUCT_ID = op.PRODUCT_ID
WHERE op.PRODUCT_ID IS NULL
GROUP BY c.CATEGORY_ID, c.CATEGORY_NAME;

-- Zad.4

SELECT 
    ORDER_NUMBER,
    IF(ORDER_STATUS IN (3, 4, 7, 10), 'Zakończone', 'Inny') AS STATUS_ZAMOWIENIA
FROM company_2025.ORDER;

SELECT 
    p.PRODUCT_NAME,
    CASE 
        WHEN i.AMOUNT = 0 THEN 'Brak'
        WHEN i.AMOUNT > 0 AND i.AMOUNT < 10 THEN 'Mała ilość'
        WHEN i.AMOUNT > 9 AND i.AMOUNT <= 30 THEN 'Średnia ilość'
        WHEN i.AMOUNT > 30 THEN 'Duża ilość'
    END AS dostepnosc
FROM PRODUCT p
JOIN INVENTORY i ON p.PRODUCT_ID = i.PRODUCT_ID;

SELECT IFNULL(TAX_IDENTIFIER, 'Klient indywidualny') AS IDENTYFIKATOR
FROM CLIENT;

-- Zad.5 

SELECT 
    CITY,
    SUBSTR(POSTAL_CODE, 1, 2) AS KOD_POCZTOWY_2
FROM CLIENT_ADDRESS;

SELECT 
    CITY,
    GROUP_CONCAT(DISTINCT SUBSTR(POSTAL_CODE, 1, 2) SEPARATOR ', ') AS UNIKALNE_KODY
FROM CLIENT_ADDRESS
GROUP BY CITY;

SELECT 
    SUBSTR(
        SUBSTR(STREET, 5),
        1,
        CHAR_LENGTH(SUBSTR(STREET, 5)) - CHAR_LENGTH(SUBSTRING_INDEX(SUBSTR(STREET, 5), ' ', -1)) - 1
    ) AS NAZWA_ULICY
FROM CLIENT_ADDRESS;


-- LAB 08
USE company_2025;

-- zad 1
SELECT c.FULL_NAME,
       ca.STREET,
       LENGTH(ca.STREET) AS dlugosc_ulicy,
       LEFT(ca.STREET, 5) AS pierwsze_5_liter
FROM CLIENT c
JOIN CLIENT_ADDRESS ca ON c.CLIENT_ID = ca.CLIENT_ID;

SELECT c.SHORT_NAME,
       at.ADDRESS_TYPE_NAME
FROM CLIENT c
LEFT JOIN CLIENT_ADDRESS ca ON c.CLIENT_ID = ca.CLIENT_ID
LEFT JOIN ADDRESS_TYPE at ON ca.ADDRESS_TYPE = at.ADDRESS_TYPE_ID;

SELECT p.PRODUCT_NAME,
       c.CATEGORY_NAME,
       LEFT(p.PRODUCT_NAME, 3) AS pierwsze_3_znaki
FROM PRODUCT p
JOIN CATEGORY c ON p.CATEGORY_ID = c.CATEGORY_ID;

SELECT DISTINCT p.PRODUCT_NAME,
                p.DESCRIPTION
FROM PRODUCT p
JOIN ORDER_POSITION op ON p.PRODUCT_ID = op.PRODUCT_ID;

-- zad 2
SELECT c.FULL_NAME,
       o.ORDER_NUMBER,
       o.ORDER_DATE,
       DATEDIFF(CURDATE(), o.ORDER_DATE) AS dni_od_zamowienia
FROM `ORDER` o
JOIN CLIENT c ON o.CLIENT_ID = c.CLIENT_ID;

SELECT o.ORDER_NUMBER,
       o.ORDER_DATE,
       os.STATUS_NAME,
       DATE_ADD(o.ORDER_DATE, INTERVAL 14 DAY) AS termin_platnosci
FROM `ORDER` o
JOIN ORDER_STATUS os ON o.ORDER_STATUS = os.STATUS_ID
WHERE os.STATUS_NAME NOT IN ('Zwrocone', 'Zamkniete');

SELECT e.FIRST_NAME,
       e.LAST_NAME,
       e.DATE_OF_EMPLOYMENT,
       DAYNAME(e.DATE_OF_EMPLOYMENT) AS dzien_tygodnia,
       d.DEPARTMENT_NAME
FROM EMPLOYEE e
LEFT JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID;

SELECT c.FULL_NAME,
       DATEDIFF(MAX(o.ORDER_DATE), MIN(o.ORDER_DATE)) AS roznica_dni
FROM CLIENT c
LEFT JOIN `ORDER` o ON c.CLIENT_ID = o.CLIENT_ID
GROUP BY c.CLIENT_ID, c.FULL_NAME;

-- zad 3
SELECT c.SHORT_NAME,
       GROUP_CONCAT(CONCAT(ca.STREET, ', ', ca.POSTAL_CODE, ' ', ca.CITY) SEPARATOR ', ') AS lista_adresow
FROM CLIENT c
LEFT JOIN CLIENT_ADDRESS ca ON c.CLIENT_ID = ca.CLIENT_ID
GROUP BY c.CLIENT_ID, c.SHORT_NAME;

SELECT CITY,
       GROUP_CONCAT(DISTINCT LEFT(POSTAL_CODE, 2) SEPARATOR ', ') AS prefiksy_kodow
FROM CLIENT_ADDRESS
GROUP BY CITY;

SELECT CONCAT(e.LAST_NAME, ' ', e.FIRST_NAME) AS pracownik,
       d.DEPARTMENT_NAME,
       DATEDIFF(CURDATE(), e.DATE_OF_EMPLOYMENT) AS dni_od_zatrudnienia
FROM EMPLOYEE e
LEFT JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID;

SELECT CONCAT(c.FULL_NAME, ' - ', c.SHORT_NAME) AS klient,
       GROUP_CONCAT(RIGHT(o.ORDER_NUMBER, 3) SEPARATOR ', ') AS koncowki_zamowien
FROM CLIENT c
LEFT JOIN `ORDER` o ON c.CLIENT_ID = o.CLIENT_ID
GROUP BY c.CLIENT_ID, c.FULL_NAME, c.SHORT_NAME;

SELECT FIRST_NAME,
       LAST_NAME,
       CONCAT(
           LOWER(LEFT(FIRST_NAME, 3)),
           UPPER(RIGHT(LAST_NAME, 4)),
           CHAR_LENGTH(FIRST_NAME) + CHAR_LENGTH(LAST_NAME)
       ) AS haslo
FROM EMPLOYEE;