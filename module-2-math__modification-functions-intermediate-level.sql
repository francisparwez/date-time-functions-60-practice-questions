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

-- Q32. Calculate the exact time elapsed since an appointment was booked

-- Retrieve the appointment ID, booking timestamp, and elapsed time since booking, expressed separately in days, hours, minutes, and seconds.

USE HospitalDB;
GO

DECLARE @CurrentDateTime DATETIME2 = SYSDATETIME ();

SELECT
    AppointmentID,
    BookingDateTime,
    DATEDIFF_BIG (
        SECOND,
        BookingDateTime,
        @CurrentDateTime
    ) / 86400 AS ElapsedDays,
    (
        DATEDIFF_BIG (
            SECOND,
            BookingDateTime,
            @CurrentDateTime
        ) % 86400
    ) / 3600 AS ElapsedHours,
    (
        DATEDIFF_BIG (
            SECOND,
            BookingDateTime,
            @CurrentDateTime
        ) % 3600
    ) / 60 AS ElapsedMinutes,
    DATEDIFF_BIG (
        SECOND,
        BookingDateTime,
        @CurrentDateTime
    ) % 60 AS ElapsedSeconds
FROM Appointments;

-- Q33. Calculate appointment waiting periods
-- Calculate the number of days between BookingDateTime and AppointmentDateTime for every appointment. Display the appointment ID, booking date, appointment date, and waiting period.
USE HospitalDB;

SELECT
    AppointmentID,
    BookingDateTime,
    AppointmentDateTime,
    DATEDIFF(
        DAY,
        BookingDateTime,
        AppointmentDateTime
    ) AS WaitingPeriod
FROM Appointments;