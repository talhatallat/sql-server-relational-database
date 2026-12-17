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
SELECT * FROM dbo.VehicleSales;  -- works, no SupID
SELECT * FROM dbo.Vehicle;       -- should fail: permission denied
UPDATE dbo.Vehicle SET Status = 'Sold' WHERE ChassisNo = 'CH-00000010'; -- still allowed

-- 4. Modify a customer: allowed (UPDATE on Customer)
UPDATE dbo.Custumer
SET CustFullName = 'Jane Murphy (updated)'
WHERE CustID = 1;
SELECT CustID, CustFullName FROM dbo.Custumer WHERE CustID = 1;

-- 5. Delete a customer: should fail; Role_Sales has no DELETE on Customer
BEGIN TRY
	DELETE FROM dbo.Custumer WHERE CustID = 1;
END TRY
BEGIN CATCH
	SELECT ERROR_NUMBER() AS ErrNum,
			ERROR_MESSAGE() AS ErrMsg; -- expected: permission denied on Custumer
END CATCH

REVERT; -- back to your own login
go
