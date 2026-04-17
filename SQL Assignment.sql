CREATE TABLE HOSPITAL(
    hospital_name VARCHAR(100),
    location VARCHAR(100),
    department VARCHAR(100),
    doctors_count INTEGER,
    patients_count INTEGER,
    admission_date DATE,
    discharge_date DATE,
    medical_expenses DECIMAL(10,2)
);

SELECT * FROM HOSPITAL;

-- 1) Total Number of Patients

SELECT SUM(patients_count) AS Total_Pateints
FROM HOSPITAL;

-- 2) Average Number of Doctors per Hospital

SELECT hospital_name , AVG(doctors_count) FROM HOSPITAL
GROUP BY hospital_name;

-- 3) Top 3 Departments with the Highest Number of Patients

SELECT department , patients_count FROM HOSPITAL ORDER BY patients_count DESC LIMIT 3;

-- 4) Hospital with the Maximum Medical Expenses

SELECT hospital_name , medical_expenses FROM HOSPITAL
ORDER BY medical_expenses DESC LIMIT 1;

--5) Daily Average Medical Expenses

SELECT 
    hospital_name,ROUND(AVG(medical_expenses / (discharge_date - admission_date + 1)), 2
    ) AS avg_daily_expense
FROM HOSPITAL
GROUP BY hospital_name;

-- 6) Longest Hospital Stay

SELECT hospital_name, location , department ,(discharge_date - admission_date) AS stay_days 
FROM HOSPITAL
ORDER BY stay_days DESC LIMIT 1;

-- 7) Total Patients Treated Per City

SELECT location , SUM(patients_count) FROM HOSPITAL
GROUP BY location;

-- 8) Average Length of Stay Per Department

SELECT department , AVG(discharge_date - admission_date) AS STAY_DEPARTMENT 
FROM HOSPITAL
GROUP BY department;

-- 9) Identify the Department with the Lowest Number of Patients

SELECT department , MIN(patients_count) AS low_patients
FROM HOSPITAL
GROUP BY department
ORDER BY low_patients
ASC LIMIT 1 ;

-- 10) Monthly Medical Expenses Report
 SELECT TO_CHAR(admission_date , 'YYYY-MM') AS month,
 SUM(medical_expenses) AS total_expenses
 FROM HOSPITAL
 GROUP BY month
 ORDER BY month;




