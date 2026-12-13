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

-- Q23. Calculate the number of days until an appointment

-- Retrieve the appointment ID, appointment date, and the number of days remaining until each appointment from the current date.

USE HospitalDB;
GO

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATEDIFF(
        DAY,
        CAST(GETDATE () AS DATE),
        CAST(AppointmentDateTime AS DATE)
    ) AS DaysUntilAppointment
FROM Appointments;

-- Q24. Calculate the number of years doctors have worked at the hospital

-- Retrieve each doctor's ID, name, joining date, and years of service.

USE HospitalDB;
GO
SELECT
    DoctorID,
    DoctorName,
    JoiningDate,
    DATEDIFF(YEAR, JoiningDate, GETDATE ()) - CASE
        WHEN MONTH(JoiningDate) > MONTH(GETDATE ())
        OR (
            MONTH(JoiningDate) = MONTH(GETDATE ())
            AND DAY(JoiningDate) > DAY(GETDATE ())
        ) THEN 1
        ELSE 0
    END AS YearsOfService
FROM Doctors;

-- Q25. Add 30 days to each appointment date

-- Retrieve each appointment's ID and original appointment date, alongside a calculated date representing 30 days after the appointment

USE HospitalDB;
GO

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATEADD (DAY, 30, AppointmentDateTime) AS NewAppointmentDate
FROM Appointments;

-- Q26. Calculate the expected payment deadline

-- The hospital allows patients 15 days to settle their bills. Retrieve each bill's ID, bill date, and calculated payment deadline.

USE HospitalDB;
GO

SELECT
    BillID,
    BillDate,
    DATEADD (DAY, 15, BillDate) AS PaymentDeadline
FROM Billing;

-- Q27. Identify the last day of each billing month

-- Retrieve each bill's ID, bill date, and the last calendar date of the month in which the bill was generated.

USE HospitalDB;
GO

SELECT
    BillID,
    BillDate,
    EOMONTH (BillDate) AS LastDayOfBillingMonth
FROM Billing;

-- Q28. Calculate the number of months since patient registration

-- Retrieve each patient's ID, name, registration date, and the number of months elapsed since registration.

USE HospitalDB;
GO

SELECT
    PatientID,
    CONCAT(FirstName, ' ', LastName) AS PatientName,
    RegistrationDate,
    DATEDIFF(
        MONTH,
        RegistrationDate,
        GETDATE ()
    ) AS MonthsSinceRegistration
FROM Patients;