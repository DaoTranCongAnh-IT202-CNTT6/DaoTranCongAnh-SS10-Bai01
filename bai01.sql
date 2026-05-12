CREATE DATABASE ss10_bai01;
USE ss10_bai01;

CREATE TABLE Patients(
Patients_ID INT PRIMARY KEY,
Full_Name VARCHAR(100),
Age INT,
Room_Number INT,
HIV_Status VARCHAR(50),
Mental_Health_History VARCHAR(255)
);

INSERT INTO patients VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

CREATE VIEW Reception_Patient_View AS
SELECT Patients_ID, Full_Name, Age, Room_Number
FROM patients
WHERE Age >=0
WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;

UPDATE Reception_Patient_View
SET Age = 30
WHERE  Patients_ID = 3;

UPDATE Reception_Patient_View
SET Age = -1
WHERE  Patients_ID = 3;