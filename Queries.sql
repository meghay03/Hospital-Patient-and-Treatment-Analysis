create database hospital;
use hospital;
select * from clean_hospital;
create database Hospital;
use Hospital;

select * from clean_hospital;

SHOW COLUMNS FROM clean_hospital;


-- Avg treatment cost per treatment.
SELECT Treatments, AVG(Bill_Amount)
FROM clean_hospital
GROUP BY Treatments;


-- Identify busiest departments.
select Medical_Condition,count(*)
from clean_hospital
group by Medical_condition
order by count(*) asc;

-- Patients with longest hospital stays.
select Name,stay_days
from clean_hospital
where stay_days>10;

-- Monthly admission/discharge statistics.
select * from clean_hospital;
select monthname(Discharge_Date),count(*) from clean_hospital group by monthname(Discharge_Date) order by count(*) asc;


-- Rank cost by treatment.
select Treatments,sum(Bill_Amount),
rank() over (order by sum(Bill_Amount) desc)
from clean_hospital
group by Treatments;


-- Stay days per treatment.
select  
    Treatments,
    AVG(stay_days) AS avg_stay_days
FROM clean_hospital
GROUP BY Treatments;


-- Medical condition per age group.
SELECT
    Age_Group,
    Medical_Condition,
    COUNT(*) AS total_patients
FROM clean_hospital
GROUP BY Age_Group, Medical_Condition
ORDER BY Age_Group, total_patients DESC;
