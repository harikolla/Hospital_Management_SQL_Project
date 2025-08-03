# Hospital Management Reporting System – SQL Project

# Project Title:

`Hospital Management Reporting System using Microsoft SQL Server`

# Project Overview

This project simulates a hospital's backend reporting system, built entirely with MS SQL Server.  
It focuses on database design, query logic, and real-world healthcare reporting use cases.  
The goal is to show how SQL is used to manage daily hospital operations and generate meaningful insights from data.

# Features

- Manage patient and doctor records.
- Track appointments and prescriptions.
- Generate analytical reports using SQL queries.
- Simulate real-world hospital workflows with dummy data.

# Technologies Used

- **Database:** MS SQL Server
- **Tools:** SQL Server Management Studio (SSMS).
- **Language:** T-SQL (Transact-SQL).

# Database Schema

**Tables:**

- `Patients (PatientID, Name, Age, Gender, AdmissionDate)`
- `Doctors (DoctorID, Name, Department)`
- `Appointments (AppID, PatientID, DoctorID, Date, Status)`
- `Prescriptions (PrescID, PatientID, Medicine, Dose, Date)`

**Relationships:**

- `Appointments` references `Patients` and `Doctors`
- `Prescriptions` references `Patients`

# Sample Data

- 5 Doctors
- 5 Patients
- 5 Appointments
- 6 Prescriptions

# Sample Queries

# 1. Appointments Per Doctor

```sql
SELECT d.Name AS Doctor, COUNT(*) AS TotalAppointments
FROM Doctors d
JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY d.Name;
2. Recent Admissions (Last 7 Days)

SELECT * FROM Patients
WHERE AdmissionDate >= DATEADD(DAY, -7, GETDATE());

3. Patients With More Than 2 Prescriptions

SELECT p.Name, COUNT(*) AS PrescriptionCount
FROM Patients p
JOIN Prescriptions pr ON p.PatientID = pr.PatientID
GROUP BY p.Name
HAVING COUNT(*) > 2;

4. Most Prescribed Medicines

SELECT Medicine, COUNT(*) AS Frequency
FROM Prescriptions
GROUP BY Medicine
ORDER BY Frequency DESC;
```

---

# Possible Extensions

- Stored procedures to automate appointment bookings
- Views for generating daily/weekly reports
- Triggers to log appointment cancellations
- Role-based data access for admin/doctor levels

# What I Learned from This Project

- How to design a normalized SQL schema.
- Writing efficient SELECT, JOIN, GROUP BY, and aggregate queries.
- Real-world thinking in terms of healthcare workflows.
- Using SQL for both storage and analytics purposes.

# How to Use

- Open the file hospital_management.sql in SSMS (SQL Server Management Studio).
- Execute the scripts in this order:
  1.  Create tables.
  2.  Insert sample data.
- Run reporting queries.
