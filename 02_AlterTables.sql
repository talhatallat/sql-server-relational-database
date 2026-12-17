-- Add foreign key relationship to Vehicle
ALTER TABLE dbo.ShipmentOffload
ADD CONSTRAINT FK_ShipmentOffload_Vehicle
FOREIGN KEY (ChassisNo)
REFERENCES dbo.Vehicle (ChassisNo);
GO