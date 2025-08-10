use project_medical_data_history;
select * from admissions;
select * from doctors;
select * from patients;
select * from province_names;
SHOW TABLES;
SELECT *FROM (SELECT attending_doctor_id AS doctor_id,patient_id,admission_date,discharge_date,diagnosis FROM admissions) AS a JOIN doctors d ON a.doctor_id = d.doctor_id;


-- Query 1
select first_name,last_name,gender from patients
 where gender='M';

-- Query 2
select first_name,last_name,concat(first_name,' ',last_name) as full_name 
from patients
where allergies is null;      

-- Query 3
select first_name from patients
where first_name like "c%";

-- Query 4
select first_name,last_name,weight
 from patients
 where weight between 100 and 120;
 
 -- Query 5
 select allergies,
 case
     when allergies is null then 'NKA'
     else allergies
 end as allergies
 from patients;
 
 -- Query 6
 select first_name,last_name,concat(first_name,' ',last_name) as full_name
 from patients;
 
 -- Query 7
 select first_name,last_name,province_name
 from patients p
 join province_names pr on p.province_id=pr.province_id;
 
 -- Query 8
 select count(birth_date) as count_b_date
 from patients
 where birth_date like '%2010';
 
 -- Query 9
 select first_name,last_name,height
 from patients
 order by height desc;
 
 -- Query 10 
 select * from patients
 where patient_id in (1,45,534,879,1000);
 
 -- Query 11
 select count(distinct(patient_id)) as total_patient
from admissions;

-- Query 12
select * from admissions
where admission_date = discharge_date;

-- Query 13
select count(patient_id)
from admissions
where patient_id = 579;

-- Query 14
select distinct(city) from patients
where province_id='NS';

-- Query 15
select first_name,last_name,birth_date from patients
where height>160 and weight>70;

-- Query 16
select distinct(birth_date) from patients
order by birth_date asc;

-- Query 17
select first_name from patients
group by first_name having count(first_name) = 1;

-- Query 18
select patient_id,first_name from patients
where first_name like "s&s" and length(first_name)>=6;

-- Query 19
select p.patient_id,p.first_name,p.last_name from patients p
join  admissions a on p.patient_id=a.patient_id
where diagnosis= 'Dementia';

-- Query 20
select first_name from patients
group by first_name
order by length(first_name)  asc,first_name asc;

-- Query 21 
select sum(CASE WHEN GENDER = 'M' THEN 1 ELSE 0 END) as total_male_patients,
sum(CASE WHEN GENDER = 'F' THEN 1 ELSE 0 END) as total_female_patients FROM patients;

-- Query 22
select sum(CASE WHEN GENDER = 'Male' THEN 1 ELSE 0 END) as total_male_patients,
sum(CASE WHEN GENDER = 'Female' THEN 1 ELSE 0 END) as total_female_patients FROM patients;

-- Query 23
select patient_id,diagnosis,count(*) as admission_count from admissions
group by patient_id,diagnosis
having count(*)>1;

-- Query 24
select city,count(patient_id) as total_patient from patients
group by city
order by total_patient desc, city asc;

-- Query 25 
select first_name,last_name,specialty from doctors;

-- Query 26
select count(allergies) as popularity,allergies from patients
where allergies is not null
group by allergies
order by popularity desc;

-- Query 27
select first_name,last_name,birth_date from patients
where year(birth_date) between 1970 and 1979
order by birth_date asc;

-- Query 28
select first_name,last_name,concat(upper(last_name),',',lower(first_name)) from patients
order by first_name; 

-- Query 29
select p.province_id,sum(height) as total_height from province_names p
join patients pt on p.province_id = pt.province_id
group by p.province_id
having total_height >= 7000;

-- Query 30
select max(weight)-min(weight) as weight_difference from patients
where last_name='Maroni';

-- Query 31
select day(admission_date) as day_of_month, count(*) as admissions_count from admissions
group by day_of_month
order by admissions_count desc, day_of_month;

-- Query 32
select floor(weight / 10) * 10 as weight_group,
count(*) as total_patients from patients
group by weight_group
order by weight_group desc;

-- Query 33
select patient_id,weight,height,
case when weight / (height / 100) >= 30 then 1 else 0 end as isobese from patients;

-- Query 34
select p.patient_id,p.first_name,p.last_name,d.specialty from patients p
join admissions a on p.patient_id = a.patient_id
join doctors d on a.attending_doctor_id = d.doctor_id
where a.diagnosis = 'epilepsy' and d.first_name = 'lisa';

-- Query 35
 SELECT
  patient_id,
  CONCAT(
    patient_id,
    LENGTH(last_name),
    YEAR(birth_date)
  ) AS temp_password
FROM
  patients
WHERE
  patient_id IN (SELECT DISTINCT patient_id FROM admissions);
  















