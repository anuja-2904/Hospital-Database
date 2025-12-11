create database hospital;
use hospital;

#Q1. Create the table Patients with the above structure.
create table patients(patient_id smallint, name varchar(20), age tinyint, gender varchar(10), disease varchar(30), doctor_id smallint);

#Q2. Create the Doctors table with the given columns.
create table doctors(doctor_id smallint, doctor_name varchar(20), specialization varchar(20), department_id smallint);

#Q3. Create the Departments table using department_id as primary key.
create table departments(department_id smallint, dept_name varchar(20));

#Q4. Create the Appointments table linked to patient_id and doctor_id as foreign keys.
create table appointments(appointment_id smallint, patient_id smallint, doctor_id smallint, appointment_date date, fees int);

#Q5. Create the Medical_Records table with record_id as the primary key.
create table medical_records(record_id smallint, patient_id smallint, diagnosis varchar(15), bill_amount int, admission_date date);

#Q6. Alter the Patients table to add a new column phone_number.
alter table patients add phone_number bigint; 

#Q7. Modify the data type of doctor_name in Doctors table.
alter table doctors modify doctor_name varchar(30);

#Q8. Drop the column gender from Patients table.
alter table patients drop column gender;

#Q9. Rename the table Medical_Records to Patient_Records.
rename table medical_records to patient_records;

#Q10. Add a NOT NULL constraint to the disease column in Patients.
alter table patients modify column disease varchar(30) NOT NULL;

insert into patients(patient_id, name, age, disease, doctor_id, phone_number) values
(1, "Rahul Sharma", 40, "Diabetes", 101, 7854129601),
(2, "Anushka Singh", 35, "Flu", 102, 7854120369),
(3, "Abhishek Raut", 65, "Heart Disease", 103, 9658743210),
(4, "Sayali Shinde", 35, "Migraine", 104, 7852369412),
(5, "Rohan Shinde", 28, "Diabetes", 101, 9654120356);

insert into doctors(doctor_id, doctor_name, specialization, department_id) values
(101, "Dr.Rakesh", 'Endocrinologist', 01),
(102, "Dr.Manisha", 'General Physician', 02),
(103, "Dr.Sanika", 'Cardiologist', 03),
(104, "Dr.Shubham", 'Neurologist', 04),
(105,"Dr.Neha", 'Orthopedic', 05);

insert into departments(department_id, dept_name) values 
(01, 'Endocrinology'),
(02, 'General Medicine'),
(03, 'Cardiology'),
(04, 'Neurology'),
(05, 'Orthopedics');

insert into appointments(appointment_id, patient_id, doctor_id, appointment_date, fees) values
(1001, 1, 101, '2025-01-10', 500),
(1002, 2, 102, '2025-01-12', 300),
(1003, 3, 103, '2025-01-15', 700),
(1004, 4, 101, '2025-01-18', 450),
(1005, 5, 104, '2025-01-20', 600);

insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(1, 1, 'HighBloodSugar', 1500, '2025-11-05'),
(2, 2, 'Free Checkup', 100, '2025-11-08'),
(3, 3, 'Free Checkup', 100, '2025-11-11'),
(4, 4, 'Joint pain', 1200, '2025-11-14'),
(5, 5, 'migraines', 900, '2025-11-17');


#Q11. Insert one complete record into the Patients table
insert into patients(patient_id, name, age, disease, doctor_id, phone_number) values
(6, "Shubhangi Deshpande", 25, "Diabetes", 101, 7858520601);

#Q12. Insert three doctors into the Doctors table
insert into doctors(doctor_id, doctor_name, specialization, department_id) values
(106, "Dr.Amit", 'Dermatologist', 06),
(107, "Dr.Priya", 'Pediatrician', 07),
(108, "Dr.Rahul", 'Psychiatrist', 08);


#Q13. Insert a new department called ‘Radiology’.
insert into departments(department_id, dept_name) values (06, 'Radiology');

#Q14. Insert an appointment with today’s date and fees = 500.
insert into appointments(appointment_id, appointment_date, fees) values (1006, "2025-11-24", 500);

#Q15. Update the doctor_id of a patient whose patient_id = 3.
update patients
set doctor_id = 103
where patient_id = 3; 

#Q16. Update the fees of all appointments to increase them by 10%.
update appointments
set fees = fees * 1.10;

#Q17. Delete the patient whose name is ‘Rohan’
delete from patients
where name = "Rahul Sharma";

#Q18. Delete all appointments where fees are less than 300
delete from appointments
where fees < 300;

#Q19. Insert a medical record for patient_id = 2 with diagnosis = ‘Flu’.
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(6, 2, 'Flu', 1500, "2025-11-20");

#Q20. Update bill_amount to 0 for all records where diagnosis = ‘Free Checkup’.
update patient_records
set bill_amount = 0
where diagnosis = 'Free Checkup';

#Q21. Create a new user named hospital_admin.
create user 'hospital_admin@localhost' identified by 'hospital123';

#Q22. Grant SELECT and INSERT privileges on Patients table to hospital_admin.
grant select on patients to 'hospital_admin@localhost';
grant insert on patients to 'hospital_admin@localhost';

#Q23. Grant UPDATE privilege on Doctors table to hospital_admin.
grant update on doctors to 'hospital_admin@localhost';

#Q24. Revoke INSERT privilege on Patients from hospital_admin.
revoke insert on patients from 'hospital_admin@localhost';

#Q25. Grant ALL privileges on Appointments table to hospital_admin.
grant all on appointments to 'hospital_admin@localhost';

#Q26. Start a transaction and insert two new patient records.
insert into patients(patient_id, name, age, disease, doctor_id, phone_number) values
(7, "Mansi pol", 25, "Malaria ", 102, 9554029601),
(8, "Anushka patil", 35, "Diabetes ", 101, 8554120569);

#Q27. Update the fees of appointment_id = 5, then rollback.
update appointments
set fees = 200
where appointment_id = 1005;
rollback;

#Q28. Delete a doctor record inside a transaction and then commit.
delete from doctors
where doctor_id = 101;
commit;

#Q29. Insert a medical record and save the change using SAVEPOINT.
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(7, 3, 'Free Checkup', 200, "2025-11-22");
savepoint save_patient_record;
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(8, 4, 'Fracture', 800, "2025-11-25");

#Q30. Undo the last operation after SAVEPOINT using ROLLBACK TO.
rollback to save_patient_record;

#Q31. Display all patients whose age > 50.
select * from patients where age > 50;

#Q32. List all doctors whose specialization = ‘Cardiology’.
select * from doctors where specialization = 'Cardiologist';

#Q33. Show all appointments where fees > 1000.
select * from appointments where fees > 100;

#Q34. Show patient name and disease where disease = ‘Diabetes’.
select patient_id,name,disease from patients where disease = 'Diabetes';

#Q35. Display all departments with department_id > 2.
select * from departments where department_id > 02;

#Q36. Show details of appointments done on a specific date.
select * from appointments where appointment_date = "2025-11-24";

#Q37. List all medical records where bill_amount > 5000.
select * from patient_records where bill_amount > 500;

#Q38. Show all patients assigned to doctor_id = 4.
select name from patients where doctor_id = 104;

#Q39. Display appointments for patient_id = 10.
select appointment_date,patient_id from appointments where patient_id = 4;

#Q40. Show all records where diagnosis = ‘Fracture’.
select * from patient_records where diagnosis = 'Fracture';

select * from appointments;
select * from patient_records;


alter table patients add city varchar(30);

update patients set city = "Pune" where patient_id = 2;
update patients set city = "Mumbai" where patient_id = 3;
update patients set city = "Nashik" where patient_id = 4;
update patients set city = "Pune" where patient_id = 5;
update patients set city = "Pune" where patient_id = 6;

#1. Display the distinct list of patient cities from the Patients table.
select distinct city from patients;

#2. Find all distinct doctor specializations.
select distinct specialization from doctors;

#3. Show distinct appointment statuses.
alter table appointments add status varchar(30);

update appointments set status = "Completed" where appointment_id = 1001;
update appointments set status = "Rescheduled" where appointment_id = 1002;
update appointments set status = "Completed" where appointment_id = 1003;
update appointments set status = "Cancelled" where appointment_id = 1004;
update appointments set status = "Cancelled" where appointment_id = 1005;
update appointments set status = "Rescheduled" where appointment_id = 1006;

select distinct status from appointments;

#4. Display patients whose age is between 30 and 50.
select name from patients where age between 30 and 50;

#5. Display bills where total_amount is between 5000 and 15000.
select * from patient_records where bill_amount between 5000 and 15000;

#6. Select doctors whose experience is not between 5 and 15 years.
alter table doctors add experience tinyint;

update doctors set experience = "2" where doctor_id = 102;
update doctors set experience = "5" where doctor_id = 103;
update doctors set experience = "10" where doctor_id = 104;
update doctors set experience = "12" where doctor_id = 105;
update doctors set experience = "20" where doctor_id = 106;
update doctors set experience = "8" where doctor_id = 107;
update doctors set experience = "15" where doctor_id = 108;

select doctor_name from doctors where experience not between 5 and 15;

#7. Show appointments scheduled between '2024-01-01' and '2024-02-01'.
select appointment_date from appointments where appointment_date between '2025-01-01' and '2025-02-01';

#8. Display patients whose city is IN ('Pune','Mumbai','Delhi').
select name,city from patients where city in ('Pune','Mumbai','Delhi');

#9. Display doctors whose specialization is IN ('Cardiology','Neurology').
select * from doctors where specialization in ('Cardiologist','Neurologist');

#10. Show appointments where status is NOT IN ('Cancelled','Rescheduled').
select * from appointments where status not in ('Cancelled','Rescheduled');

#11. Show departments where department_name is NOT IN ('ICU','Emergency').
select * from departments where dept_name not in ('ICU','Emergency');

#12. Display all patients ordered by age ascending.
select * from patients order by age asc;

#13. Display all doctors ordered by experience descending.
select * from doctors order by experience desc;

#14. Show appointments ordered by appointment_date descending.
select * from appointments order by appointment_date desc;

#15. Display billing records ordered by total_amount ascending.
select * from patient_records order by bill_amount asc;

#16. Count the number of patients in each city.
select city, count(patient_id) from patients group by city;

#17. Show number of doctors in each specialization.
select specialization, count(doctor_id) from doctors group by specialization;

#18. Show total billing amount generated by each patient.
select record_id, sum(bill_amount) from patient_records group by record_id;

#19. Show number of appointments per doctor.
select doctor_id, count(appointment_id) from appointments group by doctor_id;

#20. Show departments where the number of doctors > 5.
select department_id, count(doctor_id) from doctors group by department_id having count(doctor_id) < 5;

#21. Show cities where patient count is greater than 10.
select city, count(patient_id) from patients group by city having count(patient_id) < 10;

#22. Show doctors grouped by specialization where average experience is more than 7 years.
select specialization, avg(experience) from doctors group by specialization having avg(experience) > 7;

#23. Display the first 5 patients from the Patients table.
select * from patients limit 5;

#24. Display the first 10 appointments.
select * from appointments limit 10;

#25. Display 5 patients after skipping first 5.
select * from patients limit 5 offset 5;

#26. Display 10 billing records after skipping first 2.
select * from patient_records limit 10 offset 2;

#27. Show the top 5 highest bill amounts.
select * from patient_records 
order by bill_amount desc
limit 5 ;

#28. Display doctor list with 10 records after skipping first 10.
select * from doctors limit 3 offset 2;

#29. Show appointments for doctors with specialization IN ('Orthopedic','Dermatology') ordered by appointment_date
alter table appointments add specialization varchar(30);

update appointments set specialization = "Endocrinologist" where doctor_id = 101;
update appointments set specialization = "General Physician" where doctor_id = 102;
update appointments set specialization = "Cardiologist" where doctor_id = 103;
update appointments set specialization = "Neurologist" where doctor_id = 104;
update appointments set specialization = "Orthopedic" where doctor_id = 105;
update appointments set specialization = "Dermatologist" where doctor_id = 106;

select * from appointments
where specialization in ('Orthopedic','Dermatologist')
order by appointment_date;

#30. Group bills by payment_status and display groups having total count > 3.
alter table patient_records add payment_status varchar(20);

update patient_records set payment_status = "Paid" where record_id = 1;
update patient_records set payment_status = "Paid" where record_id = 2;
update patient_records set payment_status = "Paid" where record_id = 3;
update patient_records set payment_status = "Pending" where record_id = 4;
update patient_records set payment_status = "Pending" where record_id = 5;
update patient_records set payment_status = "Paid" where record_id = 6;
update patient_records set payment_status = "Pending" where record_id = 7;

select payment_status,count(record_id)
from patient_records
group by payment_status
having count(record_id) > 3;


#31. Show cities with patient count between 5 and 15.
select city, count(patient_id) from patients group by city having count(patient_id) between 1 and 15;

#32. Display top 3 patients who have the highest total billing amount.
select * from patient_records 
order by bill_amount desc
limit 3;

#33. Show departments ordered alphabetically, skip first 2 and display next 4.
select * from departments
order by dept_name
limit 4 offset 2;

#34.Display all appointments where appointment_time is NOT BETWEEN '10:00' and '17:00',ordered by appointment_time.
alter table appointments add appointment_time time;

update appointments set appointment_time = "10:00:00" where appointment_id = 1001;
update appointments set appointment_time = "12:00:00" where appointment_id = 1002;
update appointments set appointment_time = "08:00:00" where appointment_id = 1003;
update appointments set appointment_time = "05:00:00" where appointment_id = 1004;
update appointments set appointment_time = "13:00:00" where appointment_id = 1005;
update appointments set appointment_time = "15:00:00" where appointment_id = 1006;

select * from appointments where appointment_time not between '10:00' and '17:00'
order by appointment_time;

#35. Display the distinct cities of patients, ordered alphabetically, only first 3.
select distinct city from patients 
order by city asc
limit 3;

use hospital;

#1. Display the distinct list of cities where patients live.
select distinct city from patients;

#2. Show distinct specializations of doctors ordered alphabetically.
select distinct specialization from doctors;

#3. Display distinct appointment statuses sorted in descending order.
select distinct status from appointments;

#4. Find patients whose age is between 25 and 55.
select * from patients 
where age between 25 and 55;

#5. Display billing records where total_amount is between 7000 and 20000.
select diagnosis,sum(bill_amount)
from patient_records
group by diagnosis
having sum(bill_amount) between 7000 and 20000;

#6. Show doctors whose experience is NOT BETWEEN 3 and 12 years.
select * from doctors 
where experience not between 3 and 12;

#7. Display appointments scheduled between '2024-03-01' and '2024-04-01'.
insert into appointments(appointment_id, patient_id, doctor_id, appointment_date, fees) values
(1007, 3, 103, '2024-03-10', 500),
(1008, 4, 101, '2024-04-15', 800),
(1009, 5, 104, '2024-03-20', 300),
(1010, 1, 101, '2024-03-13', 500);

select * from appointments
where appointment_date between '2024-03-01' and '2024-04-01';

#8. Show patients whose city is IN ('Pune','Chennai','Bangalore').
insert into patients(patient_id, name, age, disease, doctor_id, phone_number,city) values
(7, "Rahul Sharma", 40, "Cold", 101, 7854156601, 'Chennai'),
(8, "Radhika Mane", 23, "Diabetes", 101, 8964129851, 'Bangalore'),
(9, "Sayali Deshmukh", 42, "Diabetes", 101, 9654129601, 'Chennai'),
(10, "Aryan Sharma", 35, "Migrane", 104, 7854128520, 'Bangalore'),
(11, "Akansha Patil", 25, "Flu", 102, 7854128501, 'Chennai');

select * from patients
where city in ('Pune','Chennai','Bangalore');

#9. Show doctors whose specialization is IN ('Orthopedic','Dermatology','Cardiology').
select * from doctors
where specialization in ('Orthopedic','Dermatologist','Cardiologist');

#10. Display appointments where status is NOT IN ('Cancelled','No Show').
select * from appointments 
where status not in ('Cancelled','No Show');

#11. Show departments where department_name is NOT IN ('ICU','Emergency','Radiology').
insert into departments(department_id, dept_name) values 
(07, 'ICU'),
(08, 'Emergency');

select * from departments
where dept_name not in ('ICU','Emergency','Radiology');

#12. Display all patients ordered by age descending.
select * from patients
order by age desc;

#13. Show all doctors ordered by experience ascending.
select * from doctors
order by experience asc;

#14. Display appointments ordered by appointment_date and appointment_time.
select * from appointments 
order by appointment_date, appointment_time;

#15. Display billing records ordered by total_amount descending.
select patient_id,sum(bill_amount) 
from patient_records
group by patient_id
order by sum(bill_amount) desc;

#16. Count number of patients in each city.
select city,count(*)
from patients
group by city;

#17. Count number of doctors in each specialization.
select doctor_id,count(*)
from doctors
group by doctor_id;

#18. Show number of appointments for each status.
select status,count(*)
from appointments
group by status;

#19. Show payment_status and total number of bills for each status.
select payment_status,count(bill_amount)
from patient_records
group by payment_status;

#20. Show specializations where average experience is more than 8 years.
select specialization,avg(experience)
from doctors
group by specialization
having avg(experience) > 8;

#21. Display cities where patient count is greater than 20.
select city,count(patient_id)
from patients
group by city
having count(patient_id) > 20;

#22. Show departments where the number of doctors is greater than 4.
insert into doctors(doctor_id, doctor_name, specialization, department_id) values
(109, "Dr.Radhika", 'Endocrinologist', 01),
(110, "Dr.Vaishnavi", 'Endocrinologist', 01),
(111, "Dr.Harshita", 'Cardiologist', 03),
(112, "Dr.Shubham", 'Cardiologist', 03),
(113,"Dr.Shubhangi", 'Cardiologist', 03),
(114, "Dr.Sayali", 'Cardiologist', 03),
(115, "Dr.Ishika", 'General Physician', 02),
(116, "Dr.Sanskruti", 'General Physician', 02),
(117, "Dr.Rohan", 'General Physician', 02),
(118,"Dr.Aryan", 'General Physician', 02);

select department_id,count(doctor_id)
from doctors
group by department_id
having count(doctor_id) > 4;

#23. Show patients aged NOT BETWEEN 30 and 60.
select * from patients
where age not between 30 and 60;

#24. Display the first 10 registered patients.
select * from patient_records
order by admission_date asc
limit 10;

#25. Display the first 5 billing records with highest amounts.
select * from patient_records
order by admission_date asc,bill_amount desc
limit 5;

#26. Display 8 appointments after skipping the first 5.
select * from appointments
limit 8 offset 5;

#27. Display 6 doctors after skipping the first 3.
select * from doctors
limit 6 offset 3;

#28. Display top 3 patients with the highest age values.
select * from patients
order by age desc
limit 3;

#29. Display the top 10 appointments with the earliest dates.
select * from appointments
order by appointment_date asc
limit 10;

#30. Show 5 unique patient cities sorted in alphabetical order.
select distinct city from patients
order by city asc
limit 5;

#31. Display cities where patient count is BETWEEN 5 and 15.
select city,count(*)
from patients
group by city
having count(*) between 5 and 15;

#32. Show statuses of appointments that appear more than 10 times.
select status,count(*) 
from appointments
group by status
having count(*) > 10;

#33. Display specializations of doctors that appear more than 5 times.
select specialization, count(*)
from appointments
group by specialization
having count(*) > 5;

#34. Show the appointment_date values that occur more than once.
select appointment_date,count(*)
from appointments
group by appointment_date
having count(*) > 1;

#35. Show floor numbers in departments that appear more than 2 times.
select floor,count(*)
from departments
group by floor
having count(*) > 2;

#36. Display gender groups where patient count is greater than 25.
select gender,count(*)
from patients
group by gender
having count(*) > 25;

#37. Show patients whose admission_date is NOT BETWEEN '2024-01-01' and '2024-02-01'.
select * from patient_records
where admission_date not between '2024-01-01' and '2024-02-01';

#38. Display departments located on floors IN (1, 2, 4, 6).
select * from departments 
where floor in (1,2,4,6);

#39. Show the top 12 bills ordered by bill_date descending.
select * from patient_records
order by bill_date asc
limit 12;

#40. Display cities of patients older than 60 and limit the result to 5.
select city,age from patients
where age > 60
limit 5;

alter table departments add floor tinyint;
update departments set floor = 1 where department_id = 01;
update departments set floor = 1 where department_id = 02;
update departments set floor = 1 where department_id = 03;
update departments set floor = 2 where department_id = 04;
update departments set floor = 2 where department_id = 05;
update departments set floor = 3 where department_id = 06;
update departments set floor = 4 where department_id = 07;
update departments set floor = 6 where department_id = 08;

select * from patient_records;
alter table patient_records add bill_date date;
update patient_records set bill_date = "2025-11-07" where record_id = 1;
update patient_records set bill_date = "2025-11-08" where record_id = 2;
update patient_records set bill_date = "2025-11-08" where record_id = 3;
update patient_records set bill_date = "2025-11-23" where record_id = 6;

insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date,payment_status,bill_date) values
(8, 1, 'HighBloodSugar', 500, '2025-11-25',"Paid","2025-11-25"),
(9, 2, 'Free Check', 0, '2025-11-24',"Paid","2025-11-24"),
(10, 7, 'Cold', 400, '2025-11-20',"Paid","2025-11-10"),
(11, 1, 'HighBloodSugar', 1000, '2025-11-11',"Paid","2025-11-12"),
(12, 8, 'Cold', 400, '2025-11-13',"Paid","2025-11-13"),
(13, 3, 'Flu', 1500, '2025-11-15',"Paid","2025-11-17"),
(14, 4, 'Fracture', 2000, '2025-11-04',"Paid","2025-11-04"),
(15, 2, 'HighBloodSugar', 500, '2025-11-05',"Paid","2025-11-05");

select * from patients;
alter table patients add gender varchar(15);
update patients set gender = "Female" where patient_id = 2;
update patients set gender = "Male" where patient_id = 3;
update patients set gender = "Female" where patient_id = 4;
update patients set gender = "Female" where patient_id = 6;
update patients set gender = "Female" where patient_id = 8;
update patients set gender = "Female" where patient_id = 9;
update patients set gender = "Female" where patient_id = 11;
update patients set gender = "Male" where patient_id = 5;
update patients set gender = "Male" where patient_id = 7;
update patients set gender = "Male" where patient_id = 10;

select * from patients;
insert into patients(patient_id, name, age, disease, doctor_id, phone_number,city,gender) values
(12, "Rahul Sharma", 63, "Heart Disease", 103, 7854128521,"Pune","Male"),
(13, "Anushka Singh", 62, "Diabetes", 101, 8954120369,"Pune","Female"),
(14, "Abhishek Raut", 65, "Diabetes", 101, 8958743210,"Pune","Male"),
(15, "Sayali Shinde", 35, "Migraine", 104, 7858569412,"Pune","Female"),
(16, "Rohan Shinde", 28, "Cold", 101, 9654120789,"Pune","Male"),
(17, "Radhika Mane", 23, "Diabetes", 101, 8964129852, 'Bangalore',"Female"),
(18, "Sayali Deshmukh", 42, "Migrane", 104, 9654129685, 'Pune',"Female"),
(19, "Aryan Sharma", 35, "Migrane", 104, 7854128520, 'Pune',"Male"),
(20, "Akansha Patil", 25, "Flu", 102, 7854128501, 'Chennai',"Female"),
(21, "Akshata Patil", 28, "High Fever", 101, 7854129601,"Pune","Female"),
(22, "Aditya Jadhav", 35, "Migrane", 104, 7854129601,"Mumbai","Male"),
(23, "Aishwarya Pol", 28, "Diabetes", 101, 7854158201,"Pune","Female"),
(24, "Arya Patil", 45, "High Fever", 101, 7858529601,"Pune","Female"),
(25, "Anisha Pokale", 20, "Diabetes", 101, 7854128963,"Pune","Female"),
(26, "Ankita Badhe", 25, "High Fever", 101, 7741023651,"Pune","Female"),
(27, "Apurva Pardeshi", 21, "Cold", 101, 7854852036,"Pune","Female"),
(28, "Arjun Raut", 36, "High Fever", 101, 8965412302,"Pune","Male"),
(29, "Arpita Dhavde", 22, "Migrane", 104, 7987541200,"Pune","Female"),
(30, "Ashwini Deshmukh", 68, "Migrane", 104, 7854185412,"Pune","Female"),
(31, "Atharav Raut", 70, "High Fever", 101, 7854129856,"Pune","Male"),
(32, "Bharati Deshmukh", 24, "Migrane", 104, 8965129601,"Pune","Female");



insert into patients(patient_id, name, age, disease, doctor_id, phone_number,city,gender) values
(33, "Aishwarya Pol", 28, "Diabetes", 101, 7854158201,"Mumbai","Female"),
(34, "Arya Patil", 45, "High Fever", 101, 7858529601,"Bangalore","Female"),
(35, "Anisha Pokale", 20, "Diabetes", 101, 7854128963,"Mumbai","Female"),
(36, "Ankita Badhe", 25, "High Fever", 101, 7741023651,"Chennai","Female"),
(37, "Apurva Pardeshi", 21, "Cold", 101, 7854852036,"Delhi","Female");

select * from appointments;
update appointments set status = "Completed" where appointment_id = 1007;
update appointments set status = "Completed" where appointment_id = 1008;
update appointments set status = "Completed" where appointment_id = 1009;
update appointments set status = "Completed" where appointment_id = 1010;

insert into appointments(appointment_id, patient_id, doctor_id, appointment_date, fees,status,appointment_time,specialization) values
(1011, 4, 101, '2024-02-10', 500,"Completed","10:00:00","Endocrinologist"),
(1012, 6, 102, '2024-08-10', 500,"Completed","08:00:00","General Physician"),
(1013, 8, 103, '2025-01-10', 500,"Completed","15:00:00","Cardiologist"),
(1014, 7, 104, '2024-03-25', 500,"Completed","19:00:00","Neurologist"),
(1015, 3, 105, '2024-12-23', 500,"Completed","14:00:00","Orthopedic"),
(1016, 2, 102, '2024-05-02', 500,"Completed","12:00:00","General Physician"),
(1017, 1, 102, '2023-12-23', 500,"Completed","16:00:00","General Physician"),
(1018, 5, 102, '2023-11-02', 500,"Completed","18:00:00","General Physician"),
(1019, 4, 102, '2023-08-22', 500,"Completed","13:00:00","General Physician"),
(1020, 2, 102, '2024-02-25', 500,"Completed","15:00:00","General Physician");

select * from patient_records;
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date,payment_status,bill_date) values
(16, 7, 'HighBloodSugar', 7000, '2024-11-05',"Paid","2024-11-10"),
(17, 8, 'Free Checkup', 10000, '2024-08-08',"Paid","2024-08-15"),
(18, 3, 'Free Checkup', 15000, '2024-05-25',"Paid","2024-06-05"),
(19, 2, 'Joint pain', 8000, '2024-02-03',"Paid","2024-02-08"),
(20, 1, 'migraines', 9000, '2024-05-03',"Paid","2024-05-10");