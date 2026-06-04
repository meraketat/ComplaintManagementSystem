-- =========================================
-- INSERT INTO Customers
-- =========================================

INSERT INTO Customers
(First_Name, Last_Name, Phone_Number, Email, Address)
VALUES
('Ahmad', 'Ali', '0791111111', 'ahmad@email.com', 'Amman'),
('Sara', 'Khaled', '0792222222', 'sara@email.com', 'Irbid');

-- =========================================
-- INSERT INTO EmployeeJobs
-- =========================================

INSERT INTO EmployeeJobs
(Job_Title)
VALUES
('Supervisor'),
('Customer Service');

-- =========================================
-- INSERT INTO Employees[dbo].[ComplaintReports]
-- =========================================

INSERT INTO Employees
(First_Name, Last_Name, Phone_Number, Email, Address, Job_ID)
VALUES
('Omar', 'Saleh', '0793333333', 'omar@email.com', 'Zarqa', 1),
('Lina', 'Ahmad', '0794444444', 'lina@email.com', 'Amman', 2);

-- =========================================
-- INSERT INTO ComplaintStatus
-- =========================================

INSERT INTO ComplaintStatus
(Status_Name)
VALUES
('Pending'),
('Closed');

-- =========================================
-- INSERT INTO ComplaintCategory
-- =========================================

INSERT INTO ComplaintCategory
(Category_Name)
VALUES
('Product Issue'),
('Delivery Issue');

-- =========================================
-- INSERT INTO Complaints
-- =========================================

INSERT INTO Complaints
(Customer_ID, Employee_ID, Status_ID, Category_ID, Complaint_Date, Complaint_Description)
VALUES
(1, 1, 1, 1, '2026-05-01', 'Damaged product'),
(2, 2, 1, 2, '2026-05-03', 'Late delivery');

-- =========================================
-- INSERT INTO ComplaintReports
-- =========================================

INSERT INTO ComplaintReports
(Complaint_ID, Report_Date)
VALUES
(1, '2026-05-05'),
(2, '2026-05-06');