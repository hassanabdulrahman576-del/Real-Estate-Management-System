CREATE DATABASE RealEstateDB;
GO
USE RealEstateDB;

CREATE TABLE Agent (
    AgentID INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20) UNIQUE NOT NULL,
    Email NVARCHAR(100),
    HireDate DATE DEFAULT GETDATE(),
    Position NVARCHAR(50)
);


CREATE TABLE Client (
    ClientID INT PRIMARY KEY IDENTITY(1,1),
    ClientName NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20) UNIQUE NOT NULL,
    Email NVARCHAR(100),
    PreferenceType NVARCHAR(50),
    Budget DECIMAL(18, 2),
    AgentID INT FOREIGN KEY REFERENCES Agent(AgentID) 
);


CREATE TABLE Property (
    PropertyID INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(200) NOT NULL,
    Type NVARCHAR(50), -- Apartment, Villa, etc.
    Price DECIMAL(18, 2),
    Area DECIMAL(10, 2),
    Location NVARCHAR(MAX),
    Status NVARCHAR(20) DEFAULT 'Available', 
    AgentID INT FOREIGN KEY REFERENCES Agent(AgentID) -- Manage Relationship
);


CREATE TABLE Contract (
    ContractID INT PRIMARY KEY IDENTITY(1,1),
    ContractDate DATE DEFAULT GETDATE(),
    FinalPrice DECIMAL(18, 2) NOT NULL,
    PaymentMethod NVARCHAR(50),
    AgentID INT FOREIGN KEY REFERENCES Agent(AgentID), -- Signs Relationship
    ClientID INT FOREIGN KEY REFERENCES Client(ClientID), -- Holds Relationship
    PropertyID INT UNIQUE FOREIGN KEY REFERENCES Property(PropertyID) -- SubjectOf Relationship (1:1)
);


CREATE TABLE PropertyInterest (
    ClientID INT FOREIGN KEY REFERENCES Client(ClientID),
    PropertyID INT FOREIGN KEY REFERENCES Property(PropertyID),
    InterestDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (ClientID, PropertyID)
);