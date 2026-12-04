-- Q21. Calculate patients' current age

-- Retrieve each patient's ID, name, date of birth, and age in years using the current date.

USE HospitalDB;
GO

SELECT
    PatientID,
    CONCAT(FirstName, ' ', LastName) AS PatientName,
    DateOfBirth,
    DATEDIFF(YEAR, DateOfBirth, GETDATE ()) - CASE
        WHEN DATEADD (
            YEAR,
            DATEDIFF(YEAR, DateOfBirth, GETDATE ()),
            DateOfBirth
        ) > CAST(GETDATE () AS DATE) THEN 1
        ELSE 0
    END AS AgeInYears
FROM Patients;

-- Q22. Calculate the number of days since patient registration

-- Retrieve each patient's ID, name, registration date, and the number of days elapsed since registration.

USE HospitalDB;
GO

SELECT
    PatientID,
    CONCAT(FirstName, ' ', LastName) AS PatientName,
    RegistrationDate,
    DATEDIFF(
        DAY,
        RegistrationDate,
        GETDATE ()
    ) AS DaysSinceRegistration
FROM Patients;