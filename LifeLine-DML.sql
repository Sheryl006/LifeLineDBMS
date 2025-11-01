use lifeline;

INSERT INTO Departments (DepartmentName, Location) VALUES
('Cardiology', 'Building A'),
('Neurology', 'Building B'),
('Pediatrics', 'Building C'),
('Radiology', 'Building D');

INSERT INTO Patients (FisrtName, LastName, Gender, DateOfBirth, Phone, Email) VALUES
('John', 'Doe', 'Male', '1985-04-12', '0712345678', 'john.doe@gmail.com'),
('Mary', 'Wanjiku', 'Female', '1992-08-25', '0723456789', 'mary.wanjiku@yahoo.com'),
('Ali', 'Hassan', 'Male', '2000-02-10', '0734567890', 'ali.hassan@gmail.com'),
('Grace', 'Njeri', 'Female', '2010-07-14', '0745678901', 'grace.njeri@gmail.com');

INSERT INTO Doctors (FirstName, LastName, Specialty, Phone, DepartmentID) VALUES
('James', 'Kamau', 'Cardiologist', '0701112233', 1),
('Sarah', 'Otieno', 'Neurologist', '0702223344', 2),
('Peter', 'Omondi', 'Pediatrician', '0703334455', 3),
('Lucy', 'Mwangi', 'Radiologist', '0704445566', 4);

INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status) VALUES
(1, 1, '2025-10-18 10:00:00', 'Pending'),
(2, 2, '2025-10-19 11:30:00', 'Completed'),
(3, 3, '2025-10-20 09:00:00', 'Pending'),
(4, 4, '2025-10-21 14:00:00', 'Cancelled');

INSERT INTO MedicalRecords (PatientID, DoctorID, Diagnosis, Treatment, RecordDate) VALUES
(1, 1, 'High blood pressure', 'Prescribed medication and regular checkup', '2025-10-01'),
(2, 2, 'Migraine', 'Pain relief medication', '2025-10-05'),
(3, 3, 'Flu and fever', 'Antibiotics and rest', '2025-10-10'),
(4, 4, 'Fracture', 'X-ray and cast', '2025-10-12');

INSERT INTO Billing (PatientID, Amount, BillDate, Status) VALUES
(1, 5000.00, '2025-10-01', 'Paid'),
(2, 3000.00, '2025-10-05', 'Unpaid'),
(3, 2500.00, '2025-10-10', 'Paid'),
(4, 4000.00, '2025-10-12', 'Unpaid');

INSERT INTO Users (UserName, Password, Role) VALUES
('admin', 'admin123', 'Admin'),
('dr_james', 'pass123', 'Doctor'),
('nurse_jane', 'nurse456', 'Nurse'),
('clerk_paul', 'clerk789', 'Clerk');