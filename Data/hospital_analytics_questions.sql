-- Connect to database (MySQL only)
USE hospital_db;

-- OBJECTIVE 1: ENCOUNTERS OVERVIEW

-- a. How many total encounters occurred each year?
select * from encounters;

select count(id) as total_incounters , year(START) as yr
from encounters
group by yr
order by yr asc;
-- b. For each year, what percentage of all encounters belonged to each encounter class
-- (ambulatory, outpatient, wellness, urgent care, emergency, and inpatient)?
select year(START) as yr ,
round (sum( case when ENCOUNTERCLASS = 'ambulatory' then 1 else 0 end) / count(*) * 100 , 1) as ambulatory,
round (sum( case when ENCOUNTERCLASS = 'outpatient' then 1 else 0 end) / count(*) * 100 , 1)  as outpatient,
round (sum( case when ENCOUNTERCLASS = 'wellness' then 1 else 0 end) / count(*) * 100 , 1)  as wellness,
round (sum( case when ENCOUNTERCLASS = 'urgentcare' then 1 else 0 end)/ count(*) * 100 , 1)  as urgent_care,
round (sum( case when ENCOUNTERCLASS = 'emergency' then 1 else 0 end)  / count(*) * 100 , 1)  as emergency,
round (sum( case when ENCOUNTERCLASS = 'inpatient' then 1 else 0 end)  / count(*) * 100 , 1) as inpatient,
count(*) as num_counters
from encounters 
group by yr
order by yr asc;


-- c. What percentage of encounters were over 24 hours versus under 24 hours?

-- OBJECTIVE 2: COST & COVERAGE INSIGHTS

-- a. How many encounters had zero payer coverage, and what percentage of total encounters does this represent?

-- b. What are the top 10 most frequent procedures performed and the average base cost for each?

-- c. What are the top 10 procedures with the highest average base cost and the number of times they were performed?

-- d. What is the average total claim cost for encounters, broken down by payer?

-- OBJECTIVE 3: PATIENT BEHAVIOR ANALYSIS

-- a. How many unique patients were admitted each quarter over time?

-- b. How many patients were readmitted within 30 days of a previous encounter?

-- c. Which patients had the most readmissions?
