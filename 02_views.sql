--Patient Demographics (Age + Gender)
CREATE OR REPLACE VIEW vw_patient_demographics AS
SELECT
    patient_id,
    gender,
    race,
    ethnicity,
    birthdate,
    CASE
        WHEN birthdate IS NULL THEN NULL
        ELSE EXTRACT(YEAR FROM AGE(CURRENT_DATE, birthdate))
    END AS age,
    CASE
        WHEN birthdate IS NULL THEN 'Unknown'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, birthdate)) < 18 THEN 'Child'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, birthdate)) BETWEEN 18 AND 35 THEN 'Young Adult'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, birthdate)) BETWEEN 36 AND 55 THEN 'Adult'
        ELSE 'Senior'
    END AS age_group,
    CASE
        WHEN deathdate IS NULL THEN 'Alive'
        ELSE 'Deceased'
    END AS vital_status
FROM patients;


--Encounter Summary (LOS + Cost)
CREATE OR REPLACE VIEW vw_encounter_summary AS
SELECT
    encounter_id,
    patient_id,
    provider,
    payer,
    encounter_type,
    start_time,
    stop_time,
    description AS encounter_description,
    total_claim_cost,
    payer_coverage,
    (total_claim_cost - payer_coverage) AS patient_out_of_pocket,
    CASE
        WHEN stop_time IS NULL OR start_time IS NULL THEN NULL
        WHEN stop_time < start_time THEN NULL
        ELSE ROUND(EXTRACT(EPOCH FROM (stop_time - start_time)) / 3600, 2)
    END AS los_hours
FROM encounters;



--Monthly Encounter Trends
CREATE OR REPLACE VIEW vw_monthly_encounters AS
SELECT
    DATE_TRUNC('month', start_time) AS month,
    COUNT(*) AS total_encounters,
    ROUND(AVG(total_claim_cost)::numeric, 2) AS avg_claim_cost,
    ROUND(SUM(total_claim_cost)::numeric, 2) AS total_claim_cost
FROM encounters
GROUP BY DATE_TRUNC('month', start_time)
ORDER BY month;


--Patient Utilization (Visits per Patient)
CREATE OR REPLACE VIEW vw_patient_utilization AS
SELECT
    patient_id,
    COUNT(*) AS visit_count,
    ROUND(AVG(total_claim_cost)::numeric, 2) AS avg_claim_cost,
    ROUND(SUM(total_claim_cost)::numeric, 2) AS total_claim_cost
FROM encounters
GROUP BY patient_id;

-- Utilization Segmentation (Low / Medium / High)
CREATE OR REPLACE VIEW vw_utilization_segments AS
SELECT
    patient_id,
    COUNT(*) AS visit_count,
    CASE
        WHEN COUNT(*) <= 10 THEN 'Low'
        WHEN COUNT(*) <= 50 THEN 'Medium'
        WHEN COUNT(*) <= 200 THEN 'High'
        ELSE 'Super Utilizer'
    END AS utilization_group
FROM encounters
GROUP BY patient_id;



--Diagnosis Frequency (Disease Burden)
CREATE OR REPLACE VIEW vw_top_conditions AS
SELECT
    description AS condition,
    COUNT(*) AS condition_events,
    COUNT(DISTINCT patient) AS patient_count
FROM conditions
GROUP BY description;


--Cost by Condition (Most Expensive Diagnoses)
CREATE OR REPLACE VIEW vw_condition_cost AS
SELECT
    c.description AS condition,
    COUNT(*) AS total_encounters,
    ROUND(AVG(e.total_claim_cost)::numeric, 2) AS avg_claim_cost,
    ROUND(SUM(e.total_claim_cost)::numeric, 2) AS total_claim_cost
FROM conditions c
JOIN encounters e
    ON c.encounter_id = e.encounter_id
GROUP BY c.description;



-- Provider Performance (Volume + Cost)
CREATE OR REPLACE VIEW vw_provider_performance AS
SELECT
    provider,
    COUNT(*) AS total_encounters,
    ROUND(AVG(total_claim_cost)::numeric, 2) AS avg_claim_cost,
    ROUND(SUM(total_claim_cost)::numeric, 2) AS total_claim_cost
FROM encounters
GROUP BY provider;


--Payer Coverage Analysis
CREATE OR REPLACE VIEW vw_payer_coverage AS
SELECT
    payer,
    COUNT(*) AS total_encounters,
    ROUND(SUM(total_claim_cost)::numeric, 2) AS total_claim_cost,
    ROUND(SUM(payer_coverage)::numeric, 2) AS total_covered,
    ROUND(
        SUM(payer_coverage) / NULLIF(SUM(total_claim_cost), 0) * 100
    , 2) AS coverage_percent
FROM encounters
GROUP BY payer;


--Length of Stay by Encounter Type

CREATE OR REPLACE VIEW vw_los_by_encounter_type AS
SELECT
    encounter_type,
    COUNT(*) AS total_encounters,
    ROUND(AVG(EXTRACT(EPOCH FROM (stop_time - start_time)) / 3600)::numeric, 2) AS avg_los_hours
FROM encounters
WHERE stop_time IS NOT NULL
  AND stop_time >= start_time
GROUP BY encounter_type;


-- Readmission / Revisit within 30 days

CREATE OR REPLACE VIEW vw_revisit_30_days AS
WITH visit_gaps AS (
    SELECT
        patient_id,
        encounter_id,
        start_time,
        LAG(start_time) OVER (
            PARTITION BY patient_id
            ORDER BY start_time
        ) AS previous_visit
    FROM encounters
)
SELECT
    patient_id,
    encounter_id,
    start_time,
    previous_visit,
    (start_time - previous_visit) AS gap_between_visits,
    CASE
        WHEN previous_visit IS NOT NULL
         AND start_time - previous_visit <= INTERVAL '30 days'
        THEN 1 ELSE 0
    END AS revisit_30_flag
FROM visit_gaps;




-- Polypharmacy Patients

CREATE OR REPLACE VIEW vw_polypharmacy AS
SELECT
    patient,
    COUNT(*) AS medication_count,
    COUNT(DISTINCT encounter_id) AS encounter_count
FROM medications
GROUP BY patient;



-- Procedure Volume by Type

CREATE OR REPLACE VIEW vw_procedure_volume AS
SELECT
    description AS procedure,
    COUNT(*) AS procedure_count,
    ROUND(AVG(base_cost)::numeric, 2) AS avg_base_cost,
    ROUND(SUM(base_cost)::numeric, 2) AS total_base_cost
FROM procedures
GROUP BY description;


























