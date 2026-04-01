-- ============================================
-- 1. CREATE DATABASE
-- ============================================
IF DB_ID('SupportDeskDb') IS NULL
BEGIN
    CREATE DATABASE SupportDeskDb;
END
GO

USE SupportDeskDb;
GO

-- ============================================
-- 2. DROP TABLES IF THEY ALREADY EXIST
-- ============================================
IF OBJECT_ID('dbo.ServiceRequests', 'U') IS NOT NULL
    DROP TABLE dbo.ServiceRequests;
GO

IF OBJECT_ID('dbo.Computers', 'U') IS NOT NULL
    DROP TABLE dbo.Computers;
GO

IF OBJECT_ID('dbo.Customers', 'U') IS NOT NULL
    DROP TABLE dbo.Customers;
GO

-- ============================================
-- 3. CREATE TABLES
-- ============================================
CREATE TABLE dbo.Customers
(
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(150) NOT NULL,
    ContactPerson NVARCHAR(100) NOT NULL,
    ContactEmail NVARCHAR(150) NOT NULL,
    ContactPhone NVARCHAR(30) NULL
);
GO

CREATE TABLE dbo.Computers
(
    ComputerId INT IDENTITY(1,1) PRIMARY KEY,
    SerialNumber NVARCHAR(50) NOT NULL UNIQUE,
    AssetTag NVARCHAR(50) NULL,
    Brand NVARCHAR(100) NOT NULL,
    Model NVARCHAR(100) NOT NULL,
    PurchaseDate DATE NULL,
    CustomerId INT NOT NULL,
    CONSTRAINT FK_Computers_Customers
        FOREIGN KEY (CustomerId) REFERENCES dbo.Customers(CustomerId)
);
GO

CREATE TABLE dbo.ServiceRequests
(
    ServiceRequestId INT IDENTITY(1,1) PRIMARY KEY,
    ComputerId INT NOT NULL,
    RequestDate DATETIME NOT NULL,
    IssueTitle NVARCHAR(200) NOT NULL,
    IssueDescription NVARCHAR(MAX) NOT NULL,
    Diagnosis NVARCHAR(MAX) NULL,
    Resolution NVARCHAR(MAX) NULL,
    TechnicianName NVARCHAR(100) NOT NULL,
    Status NVARCHAR(30) NOT NULL,
    CONSTRAINT FK_ServiceRequests_Computers
        FOREIGN KEY (ComputerId) REFERENCES dbo.Computers(ComputerId)
);
GO

-- ============================================
-- 4. INSERT CUSTOMERS
-- ============================================
INSERT INTO dbo.Customers (CompanyName, ContactPerson, ContactEmail, ContactPhone)
VALUES
('Al Noor Accounting LLC', 'Mariam Hassan', 'mariam@alnoor.ae', '+971501111111'),
('Bright Future School', 'Omar Saeed', 'omar@brightfuture.ae', '+971502222222'),
('Gulf Star Logistics', 'Fatima Al Mansoori', 'fatima@gulfstar.ae', '+971503333333');
GO

-- ============================================
-- 5. INSERT COMPUTERS
-- ============================================
INSERT INTO dbo.Computers (SerialNumber, AssetTag, Brand, Model, PurchaseDate, CustomerId)
VALUES
('SN-DEL-001', 'AT-1001', 'Dell', 'OptiPlex 7090', '2023-01-15', 1),
('SN-HP-002', 'AT-1002', 'HP', 'ProDesk 400 G7', '2022-11-10', 1),
('SN-LEN-003', 'AT-2001', 'Lenovo', 'ThinkCentre M70s', '2023-03-21', 2),
('SN-DEL-004', 'AT-3001', 'Dell', 'Latitude 5420', '2022-09-05', 3),
('SN-HP-005', 'AT-3002', 'HP', 'EliteBook 840 G8', '2023-06-18', 3);
GO

-- ============================================
-- 6. INSERT SERVICE REQUESTS
-- ============================================
INSERT INTO dbo.ServiceRequests
(
    ComputerId, RequestDate, IssueTitle, IssueDescription,
    Diagnosis, Resolution, TechnicianName, Status
)
VALUES
-- Computer 1
(1, '2024-01-10 09:15:00', 'Slow startup',
 'User reported that the computer takes more than 10 minutes to boot.',
 'Startup affected by too many background applications and low disk free space.',
 'Disabled unnecessary startup apps, cleaned temp files, and freed 25 GB of disk space.',
 'Ahmed Kareem', 'Closed'),

(1, '2024-05-06 11:00:00', 'Blue screen error',
 'Computer displayed blue screen twice during accounting software usage.',
 'Outdated graphics driver and corrupted system files.',
 'Updated drivers, ran SFC and DISM, tested system stability successfully.',
 'Sara Nabil', 'Closed'),

(1, '2025-02-14 14:30:00', 'Printer not detected',
 'The desktop stopped detecting the USB office printer.',
 'Faulty USB port on front panel.',
 'Reconfigured printer on rear USB port and documented faulty front port.',
 'Ahmed Kareem', 'Closed'),

-- Computer 2
(2, '2024-03-18 10:20:00', 'Network disconnecting',
 'Internet connection drops randomly during the day.',
 'Damaged network cable and outdated NIC driver.',
 'Replaced Ethernet cable and updated network adapter driver.',
 'Mohamed Tariq', 'Closed'),

(2, '2025-01-08 15:45:00', 'Cannot open Excel files',
 'Excel files from shared folder open very slowly or crash.',
 'Office repair required and add-in conflict detected.',
 'Repaired Office installation and disabled problematic add-in.',
 'Sara Nabil', 'Closed'),

-- Computer 3
(3, '2024-09-02 08:50:00', 'No display on monitor',
 'Computer powers on but no video output is shown.',
 'Loose display cable connection.',
 'Reconnected and secured HDMI cable.',
 'Yousef Adel', 'Closed'),

(3, '2025-03-01 13:10:00', 'Keyboard keys stuck',
 'Several keyboard keys are not responding correctly.',
 'Physical wear and dust accumulation.',
 'Replaced keyboard and cleaned workstation.',
 'Ahmed Kareem', 'Closed'),

-- Computer 4
(4, '2024-07-12 12:30:00', 'Battery drains fast',
 'Laptop battery lasts less than one hour.',
 'Battery health degraded to below acceptable threshold.',
 'Battery replacement recommended; temporary power plan optimization applied.',
 'Lina Fares', 'Open'),

(4, '2025-02-20 09:40:00', 'VPN connection failing',
 'User unable to connect to corporate VPN from home.',
 'VPN client outdated and credentials cache corrupted.',
 'Updated VPN client and reset cached credentials.',
 'Mohamed Tariq', 'Closed'),

-- Computer 5
(5, '2024-11-05 16:00:00', 'Overheating',
 'Laptop fan noise is high and chassis gets very hot.',
 'Cooling vents blocked by dust and thermal paste degradation suspected.',
 'Internal cleaning performed; thermal maintenance recommended in next visit.',
 'Lina Fares', 'Closed');
GO

-- ============================================
-- 7. QUICK TEST
-- ============================================
SELECT 
    c.SerialNumber,
    c.Brand,
    c.Model,
    cu.CompanyName,
    sr.RequestDate,
    sr.IssueTitle,
    sr.Status
FROM dbo.Computers c
INNER JOIN dbo.Customers cu ON cu.CustomerId = c.CustomerId
LEFT JOIN dbo.ServiceRequests sr ON sr.ComputerId = c.ComputerId
ORDER BY c.SerialNumber, sr.RequestDate;
GO
