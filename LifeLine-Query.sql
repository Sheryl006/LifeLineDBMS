use lifeline;

#View Patients with all their appointments and siigned doctors
SELECT 
    a.AppointmentID,
    p.FisrtName AS PatientFirstName,
    p.LastName AS PatientLastName,
    d.FirstName AS DoctorFirstName,
    d.LastName AS DoctorLastName,
    d.Specialty,
    a.AppointmentDate,
    a.Status
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
ORDER BY a.AppointmentDate;

#View billing information with patient details
SELECT 
    b.BillID,
    p.FisrtName AS PatientFirstName,
    p.LastName AS PatientLastName,
    b.Amount,
    b.BillDate,
    b.Status
FROM Billing b
JOIN Patients p ON b.PatientID = p.PatientID
ORDER BY b.BillDate DESC;

#View Doctors by department
SELECT 
    d.DoctorID,
    d.FirstName,
    d.LastName,
    d.Specialty,
    dept.DepartmentName
FROM Doctors d
JOIN Departments dept ON d.DepartmentID = dept.DepartmentID
ORDER BY dept.DepartmentName;

#View patient Medical History
SELECT 
    p.FisrtName AS PatientFirstName,
    p.LastName AS PatientLastName,
    d.FirstName AS DoctorFirstName,
    d.LastName AS DoctorLastName,
    m.Diagnosis,
    m.Treatment,
    m.RecordDate
FROM MedicalRecords m
JOIN Patients p ON m.PatientID = p.PatientID
JOIN Doctors d ON m.DoctorID = d.DoctorID
ORDER BY m.RecordDate DESC;

#View upcoming appointments
SELECT 
    a.AppointmentID,
    p.FisrtName AS PatientFirstName,
    p.LastName AS PatientLastName,
    d.FirstName AS DoctorFirstName,
    d.LastName AS DoctorLastName,
    a.AppointmentDate,
    a.Status
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
WHERE a.AppointmentDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
ORDER BY a.AppointmentDate;

#View Each doctor's patient count
SELECT 
    d.FirstName,
    d.LastName,
    d.Specialty,
    COUNT(a.PatientID) AS TotalPatients
FROM Doctors d
LEFT JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY d.DoctorID
ORDER BY TotalPatients DESC;

#View total billing summary
SELECT 
    Status,
    COUNT(BillID) AS NumberOfBills,
    SUM(Amount) AS TotalAmount
FROM Billing
GROUP BY Status;
