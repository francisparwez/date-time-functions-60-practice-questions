-- Q41. Convert a datetime value into a date

-- Retrieve each appointment's ID and timestamp, alongside the appointment date without its time component.

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    CAST(AppointmentDateTime AS DATE) AS AppointmentDateOnly
FROM Appointments;

-- Q42. Convert a date into a VARCHAR value

-- Retrieve each patient's ID and date of birth, converting the date into a character-based data type.

USE HospitalDB;
GO

SELECT
    PatientID,
    DateOfBirth,
    CONVERT(VARCHAR(10), DateOfBirth, 101) AS DateOfBirthAsString
FROM Patients;