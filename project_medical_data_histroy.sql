use project_medical_data_history;


-- Q1 — patients who's gender is 'M'
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';



-- Q2 — Patients with no allergies
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;

-- Q3 — First name starts with 'C'
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- Q4 — Weight between 100 and 120
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- Q5 — Replace NULL allergies with 'NKA'
SELECT
  patient_id,
  first_name,
  last_name,
  COALESCE(allergies, 'NKA') AS allergies
FROM patients;

-- Q6 — Full name in one column
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- Q7 — Full province name per patient (JOIN)
SELECT p.first_name, p.last_name, pn.province_name
FROM patients p
JOIN province_names pn ON p.province_id = pn.province_id;

-- Q8 — Patients born in 2010
SELECT COUNT(*) AS patients_born_2010
FROM patients
WHERE YEAR(birth_date) = 2010;

-- Q9 — Patient with greatest height
SELECT first_name, last_name, height
FROM patients
ORDER BY height DESC
LIMIT 1;

-- Q10 — Specific patient IDs
SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);

-- Q11 — Total admissions
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- Q12 — Admitted and discharged same day
SELECT *
FROM admissions
WHERE admission_date = discharge_date;

-- Q13 — Total admissions for patient 579
SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

-- Q14 — Unique cities in province 'NS'
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- Q15 — Height > 160 AND weight > 70
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160 AND weight > 70;

-- Q16 — Unique birth years, ascending
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- Q17 — First names that appear only once (HAVING)
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(*) = 1;

-- Q18 — patient_id, first_name starting AND ending with 'S', min 6 chars
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 'S%S'
  AND LENGTH(first_name) >= 6;

-- Q19 — Patients diagnosed with 'Dementia' (JOIN admissions)
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- Q20 — All first names, ordered by length then alphabetically
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name) ASC, first_name ASC;

-- Q21 & Q22 — Male and female count in same row
SELECT
  SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count,
  SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients;

-- Q23 — Same patient admitted multiple times for same diagnosis
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- Q24 — City with total patients, most to least
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;

-- Q25 — All patients and doctors with their role (UNION)
SELECT first_name, last_name, 'Patient' AS role
FROM patients
UNION
SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;

-- Q26 — All allergies by popularity, no NULLs
SELECT allergies, COUNT(*) AS popularity
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY popularity DESC;

-- Q27 — Born in 1970s, sorted earliest first
SELECT first_name, last_name, birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC;

-- Q28 — LASTNAME,firstname format, descending by first name
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS full_name
FROM patients
ORDER BY first_name DESC;

-- Q29 — province_id where sum of height >= 7000
SELECT province_id, SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;

-- Q30 — Difference between max and min weight for last name 'Maroni'
SELECT MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni';

-- Q31 — Admissions per day of month, most to least
SELECT DAY(admission_date) AS day_of_month,
       COUNT(*) AS admission_count
FROM admissions
GROUP BY DAY(admission_date)
ORDER BY admission_count DESC;

-- Q32 — Patients grouped into weight groups (e.g. 100–109 → group 100)
SELECT
  FLOOR(weight / 10) * 10 AS weight_group,
  COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

-- Q33 — isObese as 0 or 1 (BMI >= 30)
SELECT
  patient_id,
  weight,
  height,
  CASE
    WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1
    ELSE 0
  END AS isObese
FROM patients;

-- Q34 — Epilepsy patients with doctor named Lisa (3-table JOIN)
SELECT
  p.patient_id,
  p.first_name,
  p.last_name,
  d.specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';