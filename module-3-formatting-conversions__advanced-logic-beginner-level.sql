-- Q41. Convert a datetime value into a date

-- Retrieve each appointment's ID and timestamp, alongside the appointment date without its time component.

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    CAST(AppointmentDateTime AS DATE) AS AppointmentDateOnly
FROM Appointments;