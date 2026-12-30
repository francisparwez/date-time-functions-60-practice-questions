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

-- Q34. Identify overdue payments
-- The hospital requires patients to pay their bills within 15 days of the bill date. Identify unpaid and pending bills whose payment deadlines have passed. Display the bill ID, bill date, payment deadline, payment status, and number of overdue days.
USE HospitalDB;

SELECT
    BillID,
    BillDate,
    DATEADD (DAY, 15, BillDate) AS PaymentDeadline,
    PaymentStatus,
    DATEDIFF(
        DAY,
        DATEADD (DAY, 15, BillDate),
        GETDATE ()
    ) AS OverdueDays
FROM Billing
WHERE
    PaymentStatus IN ('Unpaid', 'Pending')
    AND GETDATE () > DATEADD (DAY, 15, BillDate);

-- Q35. Calculate the remaining days until the end of the billing month Retrieve each bill's ID, bill date, and the number of days remaining between its bill date and the last day of that month.
USE HospitalDB;

SELECT
    BillID,
    BillDate,
    EOMONTH (BillDate) AS EndOfMonth,
    DATEDIFF(
        DAY,
        BillDate,
        EOMONTH (BillDate)
    ) AS RemainingDays
FROM Billing;

-- Q36. Calculate monthly billing periods
-- Create a report showing each bill's ID, bill date, the first day of its billing month, and the last day of its billing month.
USE HospitalDB;

SELECT
    BillID,
    BillDate,
    DATEFROMPARTS (
        YEAR(BillDate),
        MONTH(BillDate),
        1
    ) AS FirstDayOfMonth,
    EOMONTH (BillDate) AS LastDayOfMonth
FROM Billing;

-- Q37. Calculate the hospital's monthly revenue reporting periods
-- Generate a report showing the first and last dates of every calendar month represented in the Billing table. Display each reporting month only once.
USE HospitalDB;

SELECT DISTINCT
    DATEFROMPARTS (
        YEAR(BillDate),
        MONTH(BillDate),
        1
    ) AS ReportingMonthStart,
    EOMONTH (BillDate) AS ReportingMonthEnd
FROM Billing
ORDER BY ReportingMonthStart;

-- Q38. Calculate the first day of the next month
-- For every patient registration, retrieve the registration date and calculate the first day of the following calendar month.
USE HospitalDB;

SELECT
    PatientID,
    CONCAT(FirstName, ' ', LastName) AS PatientName,
    RegistrationDate,
    DATEADD (
        MONTH,
        1,
        DATEFROMPARTS (
            YEAR(RegistrationDate),
            MONTH(RegistrationDate),
            1
        )
    ) AS FirstDayOfNextMonth
FROM Patients;

-- Q39. Calculate doctor service anniversaries
-- Retrieve each doctor's name and joining date, and calculate the date of their next work anniversary relative to the current date. If their anniversary has already passed this year, return next year's anniversary.
USE HospitalDB;

SELECT
    DoctorName,
    JoiningDate,
    CASE
		WHEN DATEADD(YEAR, DATEDIFF(YEAR, JoiningDate, GETDATE()), JoiningDate) < CAST(GETDATE() AS DATE)
			THEN DATEADD(YEAR, DATEDIFF(YEAR, JoiningDate, GETDATE()) + 1, JoiningDate)
		ELSE DATEADD(YEAR, DATEDIFF(YEAR, JoiningDate, GETDATE()), JoiningDate)
	END

AS NextAnniversary FROM Doctors;

-- Q40. Calculate the duration between billing and payment
-- Retrieve each bill's ID, bill date, payment date, and the number of days taken to complete payment. For bills that have not been paid, display an appropriate NULL value rather than calculating a payment duration.

USE HospitalDB;

SELECT
    BillID,
    BillDate,
    PaymentDate,
    DATEDIFF(DAY, BillDate, PaymentDate) AS PaymentDuration
FROM Billing;