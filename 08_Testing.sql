select * from Supplier
select * from Vehicle



/*
SET SHOWPLAN_TEXT ON;
GO

SELECT CustEmail
FROM dbo.Custumer
WHERE CustEmail = 'aoife.murphy@example.com';
GO

SET SHOWPLAN_TEXT OFF;
GO
*/

/*
SELECT
    OBJECT_NAME(i.object_id) AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.indexes AS i
WHERE i.type = 2
AND i.object_id IN (
    OBJECT_ID('dbo.Vehicle'),
    OBJECT_ID('dbo.ShipmentOffload'),
    OBJECT_ID('dbo.NCT'),
    OBJECT_ID('dbo.Custumer'),
    OBJECT_ID('dbo.Supplier')
)
ORDER BY TableName, IndexName;
GO
*/


/*
SET SHOWPLAN_TEXT ON;
GO

SELECT
    ChassisNo,
    SupID
FROM dbo.Vehicle
WHERE SupID = 1;
GO

SET SHOWPLAN_TEXT OFF;
GO
*/

/*
USE JuttCarsLtd;
GO

EXECUTE AS USER = 'User_Sales';

-- This should succeed
SELECT * FROM dbo.Vehicle;

-- This should succeed
SELECT * FROM dbo.Custumer;

-- This should fail because Sales has no
-- permission to modify supplier records
UPDATE dbo.Supplier
SET SupName = 'Test Supplier'
WHERE SupID = 1;

REVERT;
GO
*/


/*select * from Vehicle
select * from VRT
select * from Custumer
select * from Supplier
select * from NCT
select * from ShipmentOffload

SELECT ChassisNo
FROM Vehicle
WHERE ChassisNo IN (
    'JH4TEST00000000001',
    'JH4TEST00000000002',
    'JH4TEST00000000003',
    'JH4TEST00000000004',
    'JH4TEST00000000005'
);*/

/*

*/
/*
INSERT INTO Vehicle
    (ChassisNo, StockID, Manufacturer)
VALUES
    ('JH4TEST00000000004', 5, 'Toyota');
	*/


/*
-- to delete all records from Customer
DELETE FROM Supplier
GO
*/




/*
INSERT INTO Supplier
	(SupName, SupEmail, SupPhone, SupAddress)
VALUES
	('SBT Co. Ltd', NULL, NULL, 'Japan');
GO*/


/*
UPDATE Stock
SET SupID = 200
WHERE StockID IN (1, 2, 3, 4, 5);
GO
*/


/*
DELETE FROM Vehicle
GO
*/



/* -- Restore normal database access (multi)
USE master;
GO

ALTER DATABASE [JuttCarsLtd]
SET MULTI_USER;
GO
*/


/* -- to find the sessionID
USE master;
GO

SELECT
    spid AS SessionID,
    loginame AS LoginName,
    hostname AS HostName,
    program_name AS Application,
    status AS SessionStatus
FROM master..sysprocesses
WHERE dbid = DB_ID('JuttCarsLtd')
  AND spid <> @@SPID;
GO
*/


/* -- to kill the session
KILL 65;
GO
*/


/*
-- to delete JuttCarsLtd database
USE master;
GO

ALTER DATABASE [JuttCarsLtd]
SET SINGLE_USER
WITH ROLLBACK IMMEDIATE;
GO

DROP DATABASE [JuttCarsLtd];
GO
*/


/*
ALTER TABLE Stock
ALTER COLUMN AuctionGrade DECIMAL(3,1);
GO
*/




-- to Delete specific records in Stock
/*
DELETE FROM Stock
WHERE StockID IN ('5','WVWZZZAUZFD542985','8515',4,85000,'A1 U1');
GO
*/


/*
-- Delete existing database
USE master;
GO

IF DB_ID('JuttCarsLtd') IS NOT NULL
BEGIN
    ALTER DATABASE JuttCarsLtd
    SET SINGLE_USER
    WITH ROLLBACK IMMEDIATE;

    DROP DATABASE JuttCarsLtd;
END;
GO
*/