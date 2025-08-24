# 1. Załóż bazę o nazwie: School_Coding.
CREATE DATABASE School_Coding;

# 2. Załóż tabelę o nazwie: Mentors i utwórz 6 kolumn, a także dobierz i ustaw dla każdej constraints:
CREATE TABLE MENTORS (
    ID INT PRIMARY KEY,
    NAME TEXT NOT NULL,
    SURNAME TEXT NOT NULL,
    SPECIALIZATION TEXT NOT NULL,
    DATE_OF_EMPLOYMENT DATE NOT NULL,
    DATE_OF_TERMINATION DATE
);

# 3. Wprowadź dane (10 pozycji od 1 do 10). Każda pozycja ma mieć wypełnione wszystkie dane).
INSERT INTO MENTORS VALUES 
(1, 'FILIP', 'LIZAK', 'DATA SCIENCE', '2022-08-05', '2025-08-22'), 
(2, 'JAKUB', 'MIREK', 'DATA SCIENCE', '2021-08-05', '2023-08-22'), 
(3, 'MACIEK', 'DROPS', 'BACKEND', '2021-06-03', '2025-02-21'), 
(4, 'EWA', 'SWOBODNA', 'HR', '2020-01-05', '2023-08-22'),
(5, 'KINGA', 'MIREK', 'DATA SCIENCE', '2021-08-05', '2023-08-22'),
(6, 'ADAM', 'KOWALSKI', 'FRONTEND', '2022-02-10', '2024-11-15'),
(7, 'ANNA', 'NOWAK', 'UX/UI', '2023-03-12', '2026-03-12'),
(8, 'PAWEŁ', 'WIŚNIEWSKI', 'DEVOPS', '2020-09-30', '2025-09-30'),
(9, 'MONIKA', 'JABŁOŃSKA', 'QA', '2021-07-18', '2024-07-18'),
(10, 'ŁUKASZ', 'KAMIŃSKI', 'PROJECT MANAGEMENT', '2019-05-25', '2024-05-25');

# 4. Sprawdź, czy wszystkie dane wyświetlają się prawidłowo poprzez ich wyświetlenie.
SELECT*
FROM MENTORS;

# 5. Zmień Nazwisko Mentora w pozycji nr 5.
UPDATE MENTORS
SET SURNAME='KOLIBK'
WHERE ID=5;

# 6. Sprawdź, czy dane zostały zmienione, wyświetlając tylko tę pozycję.
Select *
FROM MENTORS
WHERE ID=5;

# 7. Zmień specjalizację mentora w pozycji 9.
UPDATE MENTORS
SET SPECIALIZATION="HR"
WHERE ID=9;

# 8. Sprawdź, czy dane zostały zmienione, wyświetlając tylko tę pozycję.
Select *
FROM MENTORS
WHERE ID=9;

# 9. Dodaj kolumnę o nazwie Wynagrodzenie, a także dobierz i ustaw constraints.
ALTER TABLE MENTORS 
ADD SALARY INT DEFAULT 0;

# 10. Uzupełnij kolumnę wartością 1000 dla pozycji 1,2 oraz 3.
UPDATE MENTORS
SET SALARY=1000
WHERE ID<4;

# 11. Wyświetl pozycję 1,2,3 i sprawdź, czy dane są prawidłowe.
SELECT* 
FROM MENTORS
WHERE ID<4;