# Medical Data History Analysis (MySQL)

This project analyzes a healthcare relational database (`project_medical_data_history`) using **MySQL**. It solves 34 progressively structured SQL problems covering data cleaning, string manipulation, conditional logic, aggregations, multi-table joins, and clinical metrics calculation.

## Database Schema

The database `project_medical_data_history` consists of four relational tables:
* **`patients`**: Stores patient demographics, physical metrics (`height`, `weight`), `allergies`, `birth_date`, `city`, and `province_id`.
* **`admissions`**: Tracks hospital visits including `patient_id`, `admission_date`, `discharge_date`, `diagnosis`, and `attending_doctor_id`.
* **`doctors`**: Stores physician details such as `doctor_id`, `first_name`, `last_name`, and `specialty`.
* **`province_names`**: Maps `province_id` codes to full `province_name` values.

## Key Questions & Analysis Covered (34 Queries)

1. **Data Filtering & String Formatting (Q1–Q10, Q14–Q18, Q20, Q27–Q28)**
   * Filter patients by gender, birth year (`2010`, `1970s`), height/weight thresholds, specific IDs, and allergy status (`IS NULL`).
   * Handle missing values using `COALESCE(allergies, 'NKA')` and format names using `CONCAT`, `UPPER`, `LOWER`, and `LENGTH`.
   * Perform pattern matching (`LIKE 'C%'`, `LIKE 'S%S'`) and extract unique cities and birth years using `DISTINCT`.

2. **Admissions & Clinical Insights (Q11–Q13, Q19, Q23, Q31, Q34)**
   * Count total hospital admissions, same-day discharges, and patient-specific admission histories.
   * Identify repeat admissions for the same diagnosis (`GROUP BY` + `HAVING COUNT(*) > 1`).
   * Analyze admission trends by day of the month (`DAY(admission_date)`).
   * Execute 2-table and 3-table `JOIN` queries to identify patients diagnosed with `Dementia` and `Epilepsy` along with their attending doctor's specialty.

3. **Aggregations, Grouping & Calculated Metrics (Q21–Q22, Q24–Q26, Q29–Q30, Q32–Q33)**
   * Compute side-by-side male and female patient counts using conditional aggregation (`SUM(CASE WHEN ...)`).
   * Combine patient and doctor records with role labels using `UNION`.
   * Rank cities by patient volume and allergies by frequency.
   * Group patients into 10-unit weight brackets using `FLOOR(weight / 10) * 10` and calculate clinical obesity flags (`BMI >= 30`) using `POWER(height / 100.0, 2)`.

## Tools & SQL Concepts Used

* **Database:** MySQL
* **Concepts:** `SELECT`, `WHERE`, `BETWEEN`, `IN`, `LIKE`, `DISTINCT`, `COALESCE`, `CASE WHEN`, `JOIN` (2-table & 3-table), `UNION`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, Date Functions (`YEAR`, `DAY`), String Functions (`CONCAT`, `UPPER`, `LOWER`, `LENGTH`), and Math Functions (`FLOOR`, `POWER`).

## How to Run

1. Load or create the `project_medical_data_history` database in MySQL Workbench or MySQL CLI.
2. Open the `.sql` script file in your MySQL editor.
3. Run the queries sequentially to view the analytical outputs.
