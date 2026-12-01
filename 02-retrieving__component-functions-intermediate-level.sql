-- Module 1 ‒ Retrieving and Component Functions
-- Intermediate ‒ Questions 11‒20

--Q11. Extract the hour of every appointment

--The hospital wants to analyse appointment scheduling patterns throughout the day.
--Retrieve the appointment ID, appointment timestamp, and hour of the appointment in 24-hour format

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATEPART (HOUR, AppointmentDateTime) AS HourOfAppointment,
    DATENAME (HOUR, AppointmentDateTime) AS HourOfAppointmentUsingDATENAME
FROM Appointments;

--Q12. Extract minutes and seconds from appointment timestamps

--Retrieve the appointment ID and extract the hour, minute, and second components from AppointmentDateTime into separate columns.

USE HospitalDB;

SELECT
    AppointmentID,
    DATEPART (HOUR, AppointmentDateTime) AS HourOfAppointment,
    DATEPART (MINUTE, AppointmentDateTime) AS MinuteOfAppointment,
    DATEPART (SECOND, AppointmentDateTime) AS SecondOfAppointment
FROM Appointments;

--Q13. Identify appointments scheduled during the morning, afternoon, and evening

--Create a report displaying the appointment ID, appointment timestamp, and a new column categorising appointments into:
--Morning: Before 12 PM
--Afternoon: 12 PM to 5:59 PM
--Evening: 6 PM onwards.

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    CASE
        WHEN DATEPART (HOUR, AppointmentDateTime) < 12 THEN 'Morning'
        WHEN DATEPART (HOUR, AppointmentDateTime) BETWEEN 12 AND 17  THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_of_day
FROM Appointments;

-- Q14. Extract the day number of the year for each appointment

-- Retrieve each appointment's ID, appointment date, and the numerical day of the year (1‒366) on which it occurs.

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATEPART (
        DAYOFYEAR,
        AppointmentDateTime
    ) AS NumericalDayOfYear
FROM Appointments;

-- Q15. Identify appointments scheduled on weekends
-- Retrieve appointments scheduled on Saturdays and Sundays. Display the appointment ID, appointment timestamp, and weekday name.

-- METHOD 1: Using DATENAME to filter for weekend appointments

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATENAME (WEEKDAY, AppointmentDateTime) AS day_of_week
FROM Appointments
WHERE
    DATENAME (WEEKDAY, AppointmentDateTime) IN ('Saturday', 'Sunday');

-- METHOD 2: Using DATEPART to filter for weekend appointments

SELECT @@DATEFIRST AS first_day_of_week;

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATENAME (WEEKDAY, AppointmentDateTime) AS day_of_week
FROM Appointments
WHERE
    DATEPART (WEEKDAY, AppointmentDateTime) IN (1, 7);

-- Q16. Identify patients born in each calendar quarter
-- Retrieve each patient's ID, name, date of birth, and birth quarter. Categorise their birth dates
-- into the four calendar quarters.

USE HospitalDB;

SELECT
	PatientID,
	CONCAT(FirstName, ' ', LastName) AS [Name],
	DateOfBirth,
	CONCAT('Q', DATEPART(QUARTER, DateOfBirth)) AS BirthQuarter
FROM Patients;

-- Q17. Generate a year and month reporting column

-- Retrieve each appointment's ID and timestamp, and create separate year and month components alongside a combined numerical year-month column (for example, 202501).

USE HospitalDB;

SELECT
    AppointmentID,
    AppointmentDateTime,
    DATEPART (YEAR, AppointmentDateTime) AS AppointmentYear,
    DATEPART (MONTH, AppointmentDateTime) AS AppointmentMonth,
    FORMAT(AppointmentDateTime, 'yyyyMM') AS AppointmentYearMonth
FROM Appointments;

-- Q18. Analyse patient registrations by weekday

-- Retrieve the weekday name and the number of patients registered on each weekday. Group the results by weekday.

USE HospitalDB;

SELECT
    DATENAME (WEEKDAY, RegistrationDate) AS weekday_name,
    COUNT(PatientID) AS total_patients
FROM Patients
GROUP BY
    DATENAME (WEEKDAY, RegistrationDate),
    DATEPART (WEEKDAY, RegistrationDate)
ORDER BY DATEPART (WEEKDAY, RegistrationDate);

-- Q19. Identify doctors who joined during the second half of the year

-- Retrieve doctors whose JoiningDate falls between July and December, displaying their names, joining dates, and joining month names.

USE HospitalDB;
GO

-- METHOD 1 - USING DATEPART

SELECT
    DoctorID,
    DoctorName,
    JoiningDate
FROM Doctors
WHERE
    DATEPART (MONTH, JoiningDate) BETWEEN 7 AND 12;

-- METHOD 2 - USING DATENAME

SELECT
    DoctorID,
    DoctorName,
    JoiningDate
FROM Doctors
WHERE
    DATENAME (MONTH, JoiningDate) IN (
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
    );

--Q20. Analyse appointment distribution by year and quarter

--Generate a report showing the number of appointments for each combination of calendar year and quarter. Display the year, quarter, and total appointment count.

USE HospitalDB;
GO

SELECT
    DATEPART (YEAR, AppointmentDateTime) AS CalendarYear,
    CONCAT(
        'Q',
        DATEPART (QUARTER, AppointmentDateTime)
    ) AS CalendarQuarter,
    COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY
    DATEPART (YEAR, AppointmentDateTime),
    DATEPART (QUARTER, AppointmentDateTime)
ORDER BY DATEPART (YEAR, AppointmentDateTime), DATEPART (QUARTER, AppointmentDateTime);