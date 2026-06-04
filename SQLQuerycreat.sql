
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY IDENTITY(1,1),
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Address VARCHAR(100) NOT NULL
);

CREATE TABLE EmployeeJobs (
    Job_ID INT PRIMARY KEY IDENTITY(1,1),
    Job_Title VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY IDENTITY(1,1),
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Address VARCHAR(100) NOT NULL,
    Job_ID INT,

    FOREIGN KEY (Job_ID)
    REFERENCES EmployeeJobs(Job_ID)
);

CREATE TABLE ComplaintStatus (
    Status_ID INT PRIMARY KEY IDENTITY(1,1),
    Status_Name VARCHAR(50) NOT NULL
);


CREATE TABLE ComplaintCategory (
    Category_ID INT PRIMARY KEY IDENTITY(1,1),
    Category_Name VARCHAR(50) NOT NULL
);

CREATE TABLE Complaints (
    Complaint_ID INT PRIMARY KEY IDENTITY(1,1),
    Customer_ID INT,
    Employee_ID INT,
    Status_ID INT,
    Category_ID INT,
    Complaint_Date DATE NOT NULL,
    Complaint_Description VARCHAR(255) NOT NULL,

    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID),

    FOREIGN KEY (Employee_ID)
    REFERENCES Employees(Employee_ID),

    FOREIGN KEY (Status_ID)
    REFERENCES ComplaintStatus(Status_ID),

    FOREIGN KEY (Category_ID)
    REFERENCES ComplaintCategory(Category_ID)
);

CREATE TABLE ComplaintReports (
    Report_ID INT PRIMARY KEY IDENTITY(1,1),
    Complaint_ID INT,
    Report_Date DATE NOT NULL,

    FOREIGN KEY (Complaint_ID)
    REFERENCES Complaints(Complaint_ID)
);