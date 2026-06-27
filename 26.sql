/* ===========================================================
   Database : LawFirmManagementSystem
   Description : Lawyer Management System
   =========================================================== */


IF EXISTS (SELECT * FROM sys.databases WHERE name = 'LawFirmManagementSystem')
BEGIN
    DROP DATABASE LawFirmManagementSystem;
END
GO

CREATE DATABASE LawFirmManagementSystem;
GO

USE LawFirmManagementSystem;
GO

/* ===========================================================
   Drop Tables
   =========================================================== */

DROP TABLE IF EXISTS Cases;
DROP TABLE IF EXISTS Login;
GO

/* ===========================================================
   Login Table
   =========================================================== */

CREATE TABLE Login
(
    LoginId INT IDENTITY(1,1) PRIMARY KEY,

    Username NVARCHAR(100) NOT NULL UNIQUE,

    UserPassword NVARCHAR(255) NOT NULL,

    UserRole NVARCHAR(50) NOT NULL,

    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

/* ===========================================================
   Users Table (Clients)
   =========================================================== */
 
 DROP TABLE IF EXISTS Users;

CREATE TABLE Users
(
    UserId INT IDENTITY(1,1) PRIMARY KEY,

    FullName NVARCHAR(150) NOT NULL,

    NationalId NVARCHAR(14) UNIQUE,

    PhoneNumber NVARCHAR(20) NOT NULL,

    Email NVARCHAR(100),

    Address NVARCHAR(300),

    Gender NVARCHAR(10),

    DateOfBirth DATE,

    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

/* ===========================================================
   Cases Table
   =========================================================== */

CREATE TABLE Cases
(
    CaseId INT IDENTITY(1,1) PRIMARY KEY,

    UserId INT NOT NULL,

    CaseNumber NVARCHAR(100) NOT NULL UNIQUE,

    CaseTitle NVARCHAR(200) NOT NULL,

    CaseType NVARCHAR(100) NOT NULL,

    CourtName NVARCHAR(200),

    OpponentName NVARCHAR(200),

    Description NVARCHAR(MAX),

    CaseStatus NVARCHAR(50) DEFAULT 'Open',

    FilingDate DATE,

    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Cases_Users
        FOREIGN KEY (UserId)
        REFERENCES Users(UserId)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
GO


/* ===========================================================
   Drop Table
   =========================================================== */

DROP TABLE IF EXISTS Sessions;
GO

/* ===========================================================
   Sessions Table
   =========================================================== */

CREATE TABLE Sessions
(
    SessionId INT IDENTITY(1,1) PRIMARY KEY,

    CaseId INT NOT NULL,

    SessionDate DATE NOT NULL,

    SessionTime TIME,

    SessionResult NVARCHAR(MAX),

    NextSessionDate DATE,

    Notes NVARCHAR(MAX),

    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Sessions_Cases
        FOREIGN KEY (CaseId)
        REFERENCES Cases(CaseId)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
GO




/* ===========================================================
   Drop Table
   =========================================================== */

DROP TABLE IF EXISTS Documents;
GO

/* ===========================================================
   Documents Table
   =========================================================== */

CREATE TABLE Documents
(
    DocumentId INT IDENTITY(1,1) PRIMARY KEY,

    CaseId INT NOT NULL UNIQUE,

    FileName NVARCHAR(255) NOT NULL,

    FilePath NVARCHAR(500) NOT NULL,

    FileType NVARCHAR(50),

    UploadDate DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Documents_Cases
        FOREIGN KEY (CaseId)
        REFERENCES Cases(CaseId)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
GO



/* ===========================================================
   Drop Table
   =========================================================== */

DROP TABLE IF EXISTS Payments;
GO

/* ===========================================================
   Payments Table
   =========================================================== */

CREATE TABLE Payments
(
    PaymentId INT IDENTITY(1,1) PRIMARY KEY,

    CaseId INT NOT NULL UNIQUE,

    TotalFees DECIMAL(18,2) NOT NULL,

    PaidAmount DECIMAL(18,2) DEFAULT 0,

    RemainingAmount AS (TotalFees - PaidAmount),

    PaymentStatus NVARCHAR(50) DEFAULT 'Pending',

    Notes NVARCHAR(MAX),

    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Payments_Cases
        FOREIGN KEY (CaseId)
        REFERENCES Cases(CaseId)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
GO



/* ===========================================================
   Drop Table
   =========================================================== */

DROP TABLE IF EXISTS Appointments;
GO

/* ===========================================================
   Appointments Table
   =========================================================== */

CREATE TABLE Appointments
(
    AppointmentId INT IDENTITY(1,1) PRIMARY KEY,

    CaseId INT NOT NULL,

    AppointmentDate DATE NOT NULL,

    AppointmentTime TIME NOT NULL,

    Location NVARCHAR(200),

    Purpose NVARCHAR(300),

    Notes NVARCHAR(MAX),

    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Appointments_Cases
        FOREIGN KEY (CaseId)
        REFERENCES Cases(CaseId)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
GO