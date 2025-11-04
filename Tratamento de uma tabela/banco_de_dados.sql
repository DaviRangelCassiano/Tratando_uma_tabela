USE mysql
ALTER USER 'Davi'@'localhost' IDENTIFIED WITH mysql_native_password BY 'R@ngel179';
FLUSH PRIVILEGES;

CREATE DATABASE base_de_dados;
USE base_de_dados;

CREATE TABLE tabela (
    Project_name TINYTEXT,
    Task_name TINYTEXT,
    Assigned_to TINYTEXT,
    Start_date DATE,
    Days_required INT,
    End_date DATE,
    Progress DECIMAL(4,2)
);

LOAD DATA LOCAL INFILE 'C:\\Projetos\\Amostra_Planilha.csv'
INTO TABLE tabela
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 3 ROWS;

SELECT * FROM tabela;
DELETE FROM tabela WHERE Project_name = '' OR Project_name = 'Project Name';


SELECT Assigned_to, Progress FROM tabela WHERE Progress <> 0 ORDER BY Progress DESC;
SELECT * FROM tabela WHERE Project_name = 'Marketing';

ALTER TABLE tabela ADD Progress_per_day DECIMAL(4, 2);
UPDATE tabela
SET Progress_per_day = Progress / Days_required WHERE Days_required <> 0;

INSERT INTO tabela (Project_name, Task_name, Assigned_to, Start_date, Days_required, End_date, Progress, Progress_per_day)
SELECT 'Total', NULL, COUNT(Assigned_to), NULL, SUM(Days_required), NULL, NULL, NULL
FROM tabela;
INSERT INTO tabela (Project_name, Task_name, Assigned_to, Start_date, Days_required, End_date, Progress, Progress_per_day)
SELECT 'Average',NULL, NULL, NULL, AVG(Days_required), NULL, AVG(Progress), AVG(Progress_per_day)
FROM tabela;
