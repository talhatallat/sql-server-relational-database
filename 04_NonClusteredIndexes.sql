-- =============================================
-- 1. RELATIONSHIP-BASED NON-CLUSTERED INDEXES
-- =============================================

-- Vehicle: search vehicles by supplier
CREATE NONCLUSTERED INDEX IX_Vehicle_SupID
ON dbo.Vehicle (SupID);
GO

-- Vehicle: search vehicles by registration number
CREATE NONCLUSTERED INDEX IX_Vehicle_RegNo
ON dbo.Vehicle (RegNo);
GO

-- Vehicle: search vehicles by customer
CREATE NONCLUSTERED INDEX IX_Vehicle_CustID
ON dbo.Vehicle (CustID);
GO

-- ShipmentOffload: search shipment records by chassis number
CREATE NONCLUSTERED INDEX IX_ShipmentOffload_ChassisNo
ON dbo.ShipmentOffload (ChassisNo);
GO

-- NCT: search NCT bookings by registration number
CREATE NONCLUSTERED INDEX IX_NCT_RegNo
ON dbo.NCT (RegNo);
GO


-- =============================================
-- 2. SEARCH-BASED NON-CLUSTERED INDEXES
-- =============================================

-- Customer: search customers by email address
CREATE NONCLUSTERED INDEX IX_Custumer_CustEmail
ON dbo.Custumer (CustEmail);
GO

-- Supplier: search suppliers by email address
CREATE NONCLUSTERED INDEX IX_Supplier_SupEmail
ON dbo.Supplier (SupEmail);
GO
