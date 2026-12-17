-- 1. View for Sales: vehicle details without the supplier link
CREATE VIEW dbo.VehicleSales
AS
SELECT ChassisNo,
		Status,
		Manufacturer,
		Model,
		RegNo,
		MilliageKM,
		FuelType,
		Tranmission,
		Colour,
		CustID
FROM dbo.Vehicle;
go

-- 2. Swap the table read for the view read
REVOKE SELECT ON dbo.Vehicle TO Role_Sales;
GRANT SELECT ON dbo.VehicleSales TO Role_Sales;
go

-- 3. Test as a Role_Sales user
EXECUTE AS USER = 'User_Sales';
SELECT * FROM dbo.VehicleSales;     -- works, no SupID
SELECT * FROM dbo.Vehicle;             -- should fail: permission denied
UPDATE dbo.Vehicle SET Status = 'Sold' WHERE ChassisNo = 'CH-00000010'; -- still allowed
REVERT;
go