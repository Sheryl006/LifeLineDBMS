create database lifeline;
use lifeline;

create table Departments(
DepartmentID int primary key auto_increment,
DepartmentName varchar(50) not null,
Location varchar(50)
);

create table Patients(
PatientID int primary key auto_increment,
FisrtName varchar(50) not null,
LastName varchar(50) not null,
Gender varchar(10) check(Gender in('Male','Female','Other')),
DateOfBirth date,
Phone varchar(15) unique,
Email varchar(50) unique
);

create table Doctors(
DoctorID int primary key auto_increment,
FirstName varchar(50) not null,
LastName varchar(50) not null,
Specialty varchar(50),
Phone varchar(15) unique,
DepartmentID int,
foreign key (DepartmentID) references Departments(DepartmentID)
);

create table Appointments(
AppointmentID int primary key auto_increment,
PatientID int,
DoctorID int,
AppointmentDate datetime not null,
Status varchar(20) default 'Pending',
foreign key (PatientID) references Patients(PatientID),
foreign key (DoctorID) references Doctors(DoctorID)
);

create table MedicalRecords(
RecordID int primary key auto_increment,
PatientID int,
DoctorID int,
Diagnosis varchar(255),
Treatment varchar(255),
RecordDate date not null,
foreign key (PatientID) references Patients(PatientID),
foreign key (DoctorID) references Doctors(DoctorID)
);

create table Billing(
BillID int primary key auto_increment,
PatientID int,
Amount decimal(10,2) check(Amount >= 0),
BillDate date,
Status varchar(20) default 'Unpaid',
foreign key (PatientID) references Patients(PatientID)
);

create table Users(
UserID int primary key auto_increment,
UserName varchar(50) unique not null,
Password varchar(100) not null,
Role varchar(20) check(Role in ('Admin','Doctor','Nurse','Clerk'))
);
