
-- =============================================
-- JUTT CARS LTD DATABASE
-- Microsoft SQL Server
-- Stage 1: Create database and tables
-- Primary Keys included
-- Foreign Keys will be added later
-- =============================================

IF DB_ID('JuttCarsLtd') IS NULL
BEGIN
    CREATE DATABASE JuttCarsLtd;
END;
GO

USE JuttCarsLtd;
GO

CREATE TABLE [Custumer] (
  [CustID] int identity (1,1),
  [CustFullName] varchar(100),
  [CustAdd] varchar(max),
  [CustPhoneNo] varchar(20),
  [CustEmail] varchar(150),
  [DateSold] Datetime,
  PRIMARY KEY ([CustID])
);

CREATE TABLE [VRT] (
  [RegNo] varchar(15),
  [BookingDate] Datetime,
  [VRTAddress] varchar(150),
  [NOx] int,
  [CO2] int,
  PRIMARY KEY ([RegNo])
);

CREATE TABLE [Supplier] (
  [SupID] int identity (1,1),
  [SupName] varchar(50),
  [SupEmail] varchar(100),
  [SupPhone] varchar(100),
  [SupAddress] varchar(250),
  PRIMARY KEY ([SupID])
);

CREATE TABLE [Vehicle] (
  [ChassisNo] varchar(20),
  [SupID] int,
  [RegNo] varchar(15),
  [CustID] int,
  [Manufacturer] varchar(50),
  [Model] varchar(30),
  [MilliageKM] int,
  [FuelType] varchar(10),
  [Tranmission] varchar(10),
  [Colour] varchar(20),
  [Status] varchar(10),
  PRIMARY KEY ([ChassisNo]),
  CONSTRAINT [FK_Vehicle_CustID]
    FOREIGN KEY ([CustID])
      REFERENCES [Custumer]([CustID]),
  CONSTRAINT [FK_Vehicle_RegNo]
    FOREIGN KEY ([RegNo])
      REFERENCES [VRT]([RegNo]),
  CONSTRAINT [FK_Vehicle_SupID]
    FOREIGN KEY ([SupID])
      REFERENCES [Supplier]([SupID])
);

CREATE TABLE [ShipmentOffload] (
  [CompanyName] varchar(50),
  [ChassisNo] varchar(20),
  [AgentID] int,
  [TranComName] varchar(100),
  [VesselName] varchar(50),
  [DateOfArrival] Datetime,
  PRIMARY KEY ([CompanyName])
);

CREATE TABLE [NCT] (
  [NCTBookingID] int identity (1,1),
  [RegNo] varchar(15),
  [BookingDate] dateTime,
  [Address] varchar(max),
  PRIMARY KEY ([NCTBookingID]),
  CONSTRAINT [FK_NCT_RegNo]
    FOREIGN KEY ([RegNo])
      REFERENCES [VRT]([RegNo])
);
