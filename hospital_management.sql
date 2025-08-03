
-- Table Creation
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender CHAR(1),
    AdmissionDate DATE
);

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50)
);

CREATE TABLE Appointments (
    AppID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    Date DATETIME,
    Status VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

CREATE TABLE Prescriptions (
    PrescID INT PRIMARY KEY,
    PatientID INT,
    Medicine VARCHAR(100),
    Dose VARCHAR(50),
    Date DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

-- Insert Data
INSERT INTO Doctors VALUES 
(1, 'Dr. Ramesh', 'Cardiology'),
(2, 'Dr. Sneha', 'Neurology'),
(3, 'Dr. Ahmed', 'General Medicine'),
(4, 'Dr. Priya', 'Dermatology'),
(5, 'Dr. Vinay', 'Orthopedics');

INSERT INTO Patients VALUES 
(101, 'Hari Krishna', 28, 'M', '2025-07-28'),
(102, 'Kavya Reddy', 32, 'F', '2025-07-20'),
(103, 'Suresh Kumar', 45, 'M', '2025-07-29'),
(104, 'Lakshmi Devi', 60, 'F', '2025-07-26'),
(105, 'Anil Kumar', 38, 'M', '2025-07-15');

INSERT INTO Appointments VALUES
(1001, 101, 1, '2025-07-30 10:00', 'Completed'),
(1002, 102, 2, '2025-07-28 11:30', 'Scheduled'),
(1003, 103, 1, '2025-07-25 14:00', 'Cancelled'),
(1004, 104, 3, '2025-07-27 09:00', 'Completed'),
(1005, 105, 5, '2025-07-31 16:00', 'Scheduled');

INSERT INTO Prescriptions VALUES
(1, 101, 'Paracetamol', '500mg', '2025-07-30'),
(2, 101, 'Zincovit', '1 Tablet', '2025-07-30'),
(3, 102, 'Neurobion Forte', '1 Tablet', '2025-07-28'),
(4, 103, 'Aspirin', '100mg', '2025-07-25'),
(5, 103, 'Atorvastatin', '10mg', '2025-07-25'),
(6, 103, 'Losartan', '50mg', '2025-07-25');

-- Sample Queries
-- Appointments per Doctor
SELECT d.Name AS Doctor, COUNT(*) AS TotalAppointments
FROM Doctors d
JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY d.Name;

-- Recent Admissions (Last 7 Days)
SELECT * FROM Patients
WHERE AdmissionDate >= DATEADD(DAY, -7, GETDATE());

-- Patients with >2 Prescriptions
SELECT p.Name, COUNT(*) AS PrescriptionCount
FROM Patients p
JOIN Prescriptions pr ON p.PatientID = pr.PatientID
GROUP BY p.Name
HAVING COUNT(*) > 2;

-- Most Prescribed Medicines
SELECT Medicine, COUNT(*) AS Frequency
FROM Prescriptions
GROUP BY Medicine
ORDER BY Frequency DESC;
