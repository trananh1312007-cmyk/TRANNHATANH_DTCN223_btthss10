create database btth_cntt6;

use btth_cntt6;

create table Patient (
Patient_ID varchar(5) primary key,
Full_Name varchar(100) not null,
Admission_Time datetime default current_timestamp

);

create table Vitals_Logs (
Log_ID int primary key auto_increment,
Patient_ID varchar(5) not null,
Heart_Rate int not null check (Heart_Rate > 0),
Blood_Pressure varchar(10),
Record_Time datetime default current_timestamp,
foreign key (Patient_ID) references Patient(Patient_ID)
);

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES

('BN001', 80, '120/80', NOW() - INTERVAL 30 MINUTE),
('BN001', 130, '140/90', NOW() - INTERVAL 5 MINUTE),

('BN002', 75, '118/78', NOW() - INTERVAL 20 MINUTE),
('BN002', 60, '110/70', NOW() - INTERVAL 2 MINUTE),

('BN003', 45, '90/60', NOW() - INTERVAL 10 MINUTE),
('BN003', 55, '100/70', NOW() - INTERVAL 1 MINUTE),

('BN004', 100, '130/85', NOW() - INTERVAL 50 MINUTE),
('BN004', 125, '150/95', NOW() - INTERVAL 3 MINUTE),

('BN005', 85, '125/80', NOW() - INTERVAL 40 MINUTE),

('BN006', 48, '85/60', NOW() - INTERVAL 4 MINUTE),

('BN007', 90, '120/80', NOW() - INTERVAL 35 MINUTE),
('BN007', 110, '140/88', NOW() - INTERVAL 6 MINUTE),

('BN008', 65, '110/70', NOW() - INTERVAL 25 MINUTE),

('BN009', 140, '160/100', NOW() - INTERVAL 7 MINUTE),

('BN010', 88, '122/82', NOW() - INTERVAL 15 MINUTE),
('BN010', 92, '128/84', NOW() - INTERVAL 2 MINUTE),

('BN011', 78, '118/79', NOW() - INTERVAL 60 MINUTE),

('BN012', 82, '120/80', NOW() - INTERVAL 45 MINUTE),

('BN013', 50, '95/65', NOW() - INTERVAL 55 MINUTE),

('BN014', 105, '135/88', NOW() - INTERVAL 65 MINUTE),

('BN015', 88, '120/82', NOW() - INTERVAL 75 MINUTE),

('BN016', 52, '90/60', NOW() - INTERVAL 85 MINUTE),

('BN017', 99, '130/85', NOW() - INTERVAL 95 MINUTE),

('BN018', 68, '112/72', NOW() - INTERVAL 105 MINUTE),

('BN019', 120, '145/90', NOW() - INTERVAL 115 MINUTE),

('BN020', 85, '118/80', NOW() - INTERVAL 125 MINUTE);

-- Tạo index trong bang Vitals_Logs
create index idx_patient_record_time
on Vitals_Logs (Patient_ID , Record_Time);

explain ANALYZE select * from Vitals_Logs;

-- Xây dựng Dashboard hiển thị
select
case
when v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
else 'STABLE'
end as Urgency_Level
from Vitals_Logs v
join Patient p
on v.Patient_ID = p.Patient_ID


