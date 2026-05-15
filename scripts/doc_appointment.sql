--create a database 'doc_appointment'

CREATE DATABASE doc_appointment;
GO
USE doc_appointment;

--Create the table
--Dim_Patient Table stores the data attributes

 CREATE TABLE dim_patient (
patient_id INT identity (1,1) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE)
    
    -- inserting data  
    INSERT INTO dim_patient (
    first_name,  last_name, date_of_birth
    )
    VALUES
( 'Thandi', 'Nkosi', '1990-03-15 00:00:00'),
( 'John', 'Smith', '1985-07-22 00:00:00'),
( 'Amina', 'Hassan', '1998-11-05 00:00:00'),
( 'Sipho', 'Dlamini', '1976-01-30 00:00:00'),
('Lerato', 'Mokoena', '2001-06-18 00:00:00'),
( 'David', 'Johnson', '1992-09-12 00:00:00'),
( 'Zanele', 'Khumalo', '1988-04-27 00:00:00'),
( 'Peter', 'Brown', '1979-12-03 00:00:00'),
('Nomvula', 'Ndlovu', '1995-08-09 00:00:00'),
( 'Michael', 'Williams', '1983-02-14 00:00:00'),
('Fatima', 'Khan', '1999-10-21 00:00:00'),
('Chris', 'Taylor', '1970-05-06 00:00:00'),
('Busisiwe', 'Mabaso', '1993-07-29 00:00:00'),
('Daniel', 'Anderson', '1987-11-11 00:00:00'),
('Ayanda', 'Zulu', '2000-01-01 00:00:00');

---------------------------------------------
   CREATE TABLE dim_doctor (
   doctor_id INT PRIMARY KEY,
   first_name VARCHAR(50),
   last_name VARCHAR(50),
   )
   
   INSERT INTO dim_doctor (
  doctor_id, first_name, last_name
   )

VALUES

(1, 'John', 'Smith'),
(2, 'Amina', 'Hassan'),
(3, 'Sipho', 'Dlamini'),
(4, 'Lerato', 'Mokoena'),
(5, 'David', 'Johnson');

----------------------------------------------    

 Create TABLE dim_time (
  time_id INT PRIMARY KEY,
  time_of_day TIME,
  hours INT,
  minutes INT)

  INSERT INTO dim_time (
  time_id, time_of_day,
  hours, 
  minutes
  )

  VALUES

(1,  '00:00', 0, 0),
(2,  '00:30', 0, 30),
(3,  '01:00', 1, 0),
(4,  '01:30', 1, 30),
(5,  '02:00', 2, 0),
(6,  '02:30', 2, 30),
(7,  '03:00', 3, 0),
(8,  '03:30', 3, 30),
(9,  '04:00', 4, 0),
(10, '04:30', 4, 30),
(11, '05:00', 5, 0),
(12, '05:30', 5, 30),
(13, '06:00', 6, 0),
(14, '06:30', 6, 30),
(15, '07:00', 7, 0),
(16, '07:30', 7, 30),
(17, '08:00', 8, 0),
(18, '08:30', 8, 30),
(19, '09:00', 9, 0),
(20, '09:30', 9, 30),
(21, '10:00', 10, 0),
(22, '10:30', 10, 30),
(23, '11:00', 11, 0),
(24, '11:30', 11, 30),
(25, '12:00', 12, 0),
(26, '12:30', 12, 30),
(27, '13:00', 13, 0),
(28, '13:30', 13, 30),
(29, '14:00', 14, 0),
(30, '14:30', 14, 30),
(31, '15:00', 15, 0),
(32, '15:30', 15, 30),
(33, '16:00', 16, 0),
(34, '16:30', 16, 30),
(35, '17:00', 17, 0),
(36, '17:30', 17, 30),
(37, '18:00', 18, 0),
(38, '18:30', 18, 30),
(39, '19:00', 19, 0),
(40, '19:30', 19, 30),
(41, '20:00', 20, 0),
(42, '20:30', 20, 30),
(43, '21:00', 21, 0),
(44, '21:30', 21, 30),
(45, '22:00', 22, 0),
(46, '22:30', 22, 30),
(47, '23:00', 23, 0),
(48, '23:30', 23, 30);

------------------------------------------
  Create TABLE dim_clinic (
  clinic_id INT PRIMARY KEY,
  name VARCHAR(50),
  address VARCHAR(50),
  city VARCHAR(50)
  )

   INSERT INTO dim_clinic (
  clinic_id,
  name,
  address, 
  city
  )

  VALUES

  (1, 'Central Medical Centre', '123 Main Street', 'Johannesburg'),
(2, 'Sandton Health Clinic', '45 Rivonia Road', 'Sandton'),
(3, 'Rosebank Family Practice', '78 Oxford Road', 'Rosebank'),
(4, 'Pretoria North Clinic', '234 Lavender Street', 'Pretoria'),
(5, 'Eastgate Medical Hub', '12 Bradford Road', 'Bedfordview'),
(6, 'Midrand Health Centre', '89 Grand Central Boulevard', 'Midrand'),
(7, 'Centurion Wellness Clinic', '56 Lenchen Avenue', 'Centurion'),
(8, 'Fourways Medical Plaza', '167 William Nicol Drive', 'Fourways'),
(9, 'Soweto Community Clinic', '45 Chris Hani Road', 'Soweto'),
(10, 'Randburg Primary Care', '234 Republic Road', 'Randburg'),
(11, 'Benoni East Clinic', '67 Tom Jones Street', 'Benoni'),
(12, 'Krugersdorp Medical Centre', '123 Monument Road', 'Krugersdorp'),
(13, 'Kempton Park Health Services', '78 Atlas Road', 'Kempton Park'),
(14, 'Roodepoort Family Clinic', '34 Ontdekkers Road', 'Roodepoort'),
(15, 'Alberton Medical Practice', '156 Voortrekker Road', 'Alberton');


   Create TABLE doctor_appointment_facts (
   appointment_id INT PRIMARY KEY,
   -- Foreign Keys (Dimensions)
  patient_id INT,
  time_id INT,
  doctor_id INT,
  clinic_id INT,
  date_id INT,
  duration_minutes INT,
  appointment_cost INT,
  appointment_count INT,
)

  INSERT INTO doctor_appointment_facts (
  appointment_id, patient_id, time_id,doctor_id,clinic_id,date_id, duration_minutes,appointment_cost,appointment_count
  )

  VALUES

(1, 101, 900, 201, 1, 20240101, 30, 500, 1),
(2, 102, 901, 202, 2, 20240101, 45, 750, 1),
(3, 103, 902, 203, 3, 20240102, 20, 400, 1),
(4, 104, 903, 204, 1, 20240102, 60, 950, 1),
(5, 105, 904, 201, 2, 20240103, 30, 550, 1),
(6, 101, 905, 202, 3, 20240103, 15, 300, 1),
(7, 106, 906, 203, 4, 20240104, 50, 800, 1),
(8, 107, 907, 204, 5, 20240104, 25, 450, 1),
(9, 108, 908, 201, 6, 20240105, 40, 700, 1),
(10, 109, 909, 202, 7, 20240105, 35, 650, 1),
(11, 110, 910, 203, 1, 20240106, 30, 500, 1),
(12, 102, 911, 204, 2, 20240106, 20, 400, 1),
(13, 103, 912, 201, 3, 20240107, 45, 750, 1),
(14, 104, 913, 202, 4, 20240107, 60, 950, 1),
(15, 105, 914, 203, 5, 20240108, 30, 550, 1),
(16, 106, 915, 204, 6, 20240108, 25, 450, 1),
(17, 107, 916, 201, 7, 20240109, 35, 600, 1),
(18, 108, 917, 202, 1, 20240109, 40, 700, 1),
(19, 109, 918, 203, 2, 20240110, 50, 850, 1),
(20, 110, 919, 204, 3, 20240110, 30, 500, 1);

 

------------------------------------------------------------------
 

