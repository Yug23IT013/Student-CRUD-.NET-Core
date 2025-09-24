-- Student Information Web Application Database Initialization Script
-- Execute this script to create the database and populate with sample data

-- Create database if it doesn't exist
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'StudentDBCORE')
BEGIN
    CREATE DATABASE StudentDBCORE;
END
GO

-- Use the database
USE StudentDBCORE;
GO

-- Drop table if it exists (for clean setup)
IF OBJECT_ID('StudentCore', 'U') IS NOT NULL
BEGIN
    DROP TABLE StudentCore;
END
GO

-- Create StudentCore table
CREATE TABLE StudentCore (
    Id int IDENTITY(1,1) PRIMARY KEY,
    Name nvarchar(100) NOT NULL,
    Age int NOT NULL CHECK (Age >= 5 AND Age <= 100),
    Department nvarchar(50) NOT NULL,
    CreatedDate datetime2 DEFAULT GETDATE(),
    ModifiedDate datetime2 DEFAULT GETDATE()
);
GO

-- Create indexes for better performance
CREATE INDEX IX_StudentCore_Name ON StudentCore(Name);
CREATE INDEX IX_StudentCore_Department ON StudentCore(Department);
GO

-- Insert sample data
INSERT INTO StudentCore (Name, Age, Department) VALUES
('John Doe', 20, 'Computer Science'),
('Jane Smith', 22, 'Mathematics'),
('Mike Johnson', 21, 'Physics'),
('Sarah Wilson', 19, 'Chemistry'),
('David Brown', 23, 'Engineering'),
('Lisa Garcia', 20, 'Biology'),
('Robert Davis', 24, 'Computer Science'),
('Emily Anderson', 21, 'Mathematics'),
('James Wilson', 22, 'Physics'),
('Maria Rodriguez', 19, 'Chemistry'),
('Christopher Lee', 25, 'Engineering'),
('Ashley Taylor', 20, 'Biology'),
('Matthew Martinez', 23, 'Computer Science'),
('Jessica White', 21, 'Mathematics'),
('Daniel Harris', 22, 'Physics');
GO

-- Verify the data was inserted
SELECT 'Total students inserted: ' + CAST(COUNT(*) AS VARCHAR(10)) AS Result
FROM StudentCore;
GO

-- Display sample of inserted data
SELECT TOP 5 * FROM StudentCore ORDER BY Id;
GO

PRINT 'Database initialization completed successfully!';
PRINT 'Connection String: Server=(localdb)\mssqllocaldb;Database=StudentDBCORE;Trusted_Connection=True;MultipleActiveResultSets=true';