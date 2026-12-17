-- Q31. Calculate the exact age of patients

-- Calculate each patient's age in completed years, ensuring that patients whose birthdays have not yet occurred this year are not incorrectly counted as having reached their next age.

USE HospitalDB;
GO

SELECT
    PatientID,
    CONCAT(FirstName, ' ', LastName) AS PatientName,
    Gender,
    DateOfBirth,
    DATEDIFF(YEAR, DateOfBirth, GETDATE ()) - CASE
        WHEN MONTH(DateOfBirth) > MONTH(GETDATE ())
        OR (
            MONTH(DateOfBirth) = MONTH(GETDATE ())
            AND DAY(DateOfBirth) > DAY(GETDATE ())
        ) THEN 1
        ELSE 0
    END AS ExactAge
FROM Patients;