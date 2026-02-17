-- Write a SQL query to normalize a table into First Normal Form (1NF).

-- regualr tabel with repeated gropus
create table orders (
	order_ID int,
    Customer_name varchar(100),
    product_name varchar(100)
    );

-- -- Normalize the table into 1NF by splitting repeating groups.
create table oreders_inf(
	order_ID int,
    Customer_name varchar(100),
    product_name varchar(100)
    );

-- Write a SQL query to resolve partial dependencies and achieve 2NF.
-- Original table with partial dependency.
create table orederss(
	order_id1 int,
    Customer_name varchar(45),
    Customer_id int,
    Product_id int,
    order_id int
    );
-- Resolve partial dependency by splitting into two tables.
create table order21 (
		order_id1 int,
        Product_id int,
        order_id int
        );
create table Customer21(
		Customer_name varchar(45),
        Customer_id int,
		FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
/*==================================================================================================================================================================================*/
        
        
-- Eliminating Transitive Dependencies for Third Normal Form (3NF)
-- Write a SQL query to eliminate transitive dependencies and achieve 3NF.
-- Original table with transitive dependency.
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    DepartmentID INT,
    DepartmentName VARCHAR(100),
    Salary DECIMAL(10, 2)
);
-- Eliminate transitive dependency by splitting into two tables.
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);
CREATE TABLE Employees_3NF (
    EmployeeID INT PRIMARY KEY,
    DepartmentID INT,
    Salary DECIMAL(10, 2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

/*==================================================================================================================================================================================*/
-- Achieving Boyce-Codd Normal Form (BCNF)
-- Write a SQL query to resolve overlapping candidate keys and achieve BCNF.
-- Original table with overlapping candidate keys.
CREATE TABLE Courses (
    CourseID INT,
    InstructorID INT,
    InstructorName VARCHAR(100),
    PRIMARY KEY (CourseID, InstructorID)
);
-- Resolve overlapping candidate keys by splitting into two tables.
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    InstructorName VARCHAR(100)
);
CREATE TABLE Courses_BCNF (
    CourseID INT,
    InstructorID INT,
    PRIMARY KEY (CourseID, InstructorID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);
/*
Explanation:

Purpose of the Query:
The goal is to resolve overlapping candidate keys and achieve BCNF.

Key Components:
- Instructors: Stores instructor details independently.
- Courses_BCNF: Links courses to instructors via a foreign key.

Why use BCNF?
BCNF eliminates anomalies caused by overlapping candidate keys.
It ensures that every determinant is a candidate key.

Real-World Application:
In educational systems, separating instructor details avoids conflicts in course assignments.
*/

/*==================================================================================================================================================================================*/
-- Identifying and Resolving Update Anomalies
-- Write a SQL query to identify and resolve update anomalies in a poorly designed table.
-- Poorly designed table with update anomalies.
CREATE TABLE Students (
    StudentID INT,
    CourseID INT,
    CourseName VARCHAR(100),
    InstructorName VARCHAR(100)
);
-- Resolve anomalies by normalizing into three tables.
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100)
);
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    InstructorName VARCHAR(100)
);
CREATE TABLE StudentCourses (
    StudentID INT,
    CourseID INT,
    InstructorID INT,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);
/*
Explanation:

Purpose of the Query :
The goal is to identify update anomalies and resolve them through normalization.
Key Components :
Courses and Instructors: Store course and instructor details independently.
StudentCourses: Links students to courses and instructors.
Why Resolve Anomalies? :
Update anomalies occur when changes to one attribute require updates in multiple rows.
Normalization ensures consistency and reduces maintenance effort.
*/
/*==================================================================================================================================================================================*/

-- Designing a Junction Table for Many-to-Many Relationships
-- Write a SQL query to design a junction table for a many-to-many relationship.

-- Tables representing entities in a many-to-many relationship.
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100)
);
-- Junction table to resolve many-to-many relationship.
CREATE TABLE StudentCourses (
    StudentID INT,
    CourseID INT,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
/*
Explanation:

Purpose of the Query :
The goal is to design a junction table to represent a many-to-many relationship between students and courses.
Key Components :
StudentCourses: Links students to courses using foreign keys.
Composite primary key ensures unique combinations of student and course IDs.
Why use Junction Tables? :
Junction tables resolve many-to-many relationships by introducing an intermediary table.
They simplify querying and maintaining relationships.
Real-World Application :
In enrollment systems, junction tables track which students are enrolled in which courses.
*/
/*==================================================================================================================================================================================*/
-- Denormalizing for Performance Optimization
-- Write a SQL query to denormalize a database for improved query performance.
-- Normalized tables.
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
-- Denormalized table for faster reporting.
CREATE TABLE CustomerOrders_Denormalized AS
SELECT o.OrderID, c.CustomerName, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;

/*
Explanation:

Purpose of the Query :
The goal is to denormalize a database to improve query performance for reporting purposes.
Key Components :
CustomerOrders_Denormalized: Combines customer and order details into a single table.
Reduces the need for joins during reporting queries.
Why Denormalize? :
Denormalization improves read performance by reducing the number of joins.
It is useful for read-heavy workloads like dashboards.
Real-World Application :
In analytics systems, denormalized tables speed up complex reports.
*/
/*========================================================================================================================================================================*/
-- Designing a Surrogate Key for Entity Identification
-- Write a SQL query to design a surrogate key for entity identificatio

-- Table without a natural primary key.
CREATE TABLE Employees (
    SSN VARCHAR(11), -- Social Security Number (not ideal as a primary key).
    Name VARCHAR(100),
    Department VARCHAR(100)
);

-- Add a surrogate key for better identification.
ALTER TABLE Employees ADD EmployeeID INT IDENTITY(1,1) PRIMARY KEY;

/*=========================================================================================================================================================================*/
-- Resolving Insertion Anomalies in Database Design
-- Write a SQL query to resolve insertion anomalies in a poorly designed table.
-- Poorly designed table with insertion anomalies.
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    ManagerID INT,
    ManagerName VARCHAR(100)
);

-- Resolve anomalies by separating manager details.
CREATE TABLE Managers (
    ManagerID INT PRIMARY KEY,
    ManagerName VARCHAR(100)
);

CREATE TABLE Departments_Normalized (
    DepartmentID INT PRIMARY KEY,
    ManagerID INT,
    FOREIGN KEY (ManagerID) REFERENCES Managers(ManagerID)
);
/*
Explanation:

Purpose of the Query :
The goal is to resolve insertion anomalies by separating related attributes into their own tables.
Key Components :
Managers: Stores manager details independently.
Departments_Normalized: Links departments to managers via a foreign key.
Why Resolve Insertion Anomalies? :
Insertion anomalies occur when inserting data requires unnecessary or incomplete information.
Normalization ensures that all required data can be inserted without constraints.
*/
/*=========================================================================================================================================================================*/

-- Designing a Star Schema for Data Warehousing
-- Write a SQL query to design a star schema for a data warehouse.
-- Fact table.
CREATE TABLE SalesFact (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    CustomerID INT,
    DateID INT,
    Quantity INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (DateID) REFERENCES Dates(DateID)
);

-- Dimension tables.
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

CREATE TABLE Dates (
    DateID INT PRIMARY KEY,
    Date DATE
);
/*
Explanation:

Purpose of the Query :
The goal is to design a star schema for efficient data warehousing and reporting.
Key Components :
SalesFact: Central fact table storing metrics like quantity and amount.
Products, Customers, Dates: Dimension tables providing context for analysis.
Why Use Star Schema? :
Star schemas simplify queries and improve performance for analytical workloads.
They provide a clear structure for multidimensional analysis.
Real-World Application :
In retail analytics, star schemas enable quick insights into sales trends.
Notes:

Star schemas are optimized for read-heavy operations like reporting.
Use surrogate keys in dimension tables for flexibility.
Important Considerations:
Balance simplicity with the need for detailed dimensions.
*/
/*=========================================================================================================================================================================*/