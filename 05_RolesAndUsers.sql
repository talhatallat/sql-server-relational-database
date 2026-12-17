-- Step 1. CREATE DATABASE ROLES
CREATE ROLE Role_Admin; 
CREATE ROLE Role_Procurement; 
CREATE ROLE Role_Shipping; 
CREATE ROLE Role_Compliance;
CREATE ROLE Role_Sales;


--Step 2. CREATE LOGINS (SQL Server Authentication)
-- Admin Login 
CREATE LOGIN Login_Admin WITH PASSWORD = 'StrongPass123!', 
CHECK_POLICY = OFF; 
CREATE USER User_Admin FOR LOGIN Login_Admin;
-- Procurement Login 
CREATE LOGIN Login_Procurement WITH PASSWORD = 'StrongPass123!', 
CHECK_POLICY = OFF; 
CREATE USER User_Procurement FOR LOGIN Login_Procurement;
-- Shipping AIS Agent Login 
CREATE LOGIN Login_AIS_Agent WITH PASSWORD = 'StrongPass123!', 
CHECK_POLICY = OFF; 
CREATE USER User_AIS_Agent FOR LOGIN Login_AIS_Agent;
-- Compliance / Contractor - outsourced
CREATE LOGIN Login_Contractor WITH PASSWORD = 'StrongPass123!', 
CHECK_POLICY = OFF; 
CREATE USER User_Contractor FOR LOGIN Login_Contractor;
-- Sales Login
 CREATE LOGIN Login_Sales WITH PASSWORD = 'StrongPass123!', 
CHECK_POLICY = OFF; 
CREATE USER User_Sales FOR LOGIN Login_Sales;


-- Step 3. ADD USERS TO ROLES
ALTER ROLE Role_Admin ADD MEMBER User_Admin; 
ALTER ROLE Role_Procurement ADD MEMBER User_Procurement; 
ALTER ROLE Role_Shipping ADD MEMBER User_AIS_Agent; 
ALTER ROLE Role_Compliance ADD MEMBER User_Contractor;
ALTER ROLE Role_Sales ADD MEMBER User_Sales;


-- Step 4. Grant Roles necessary permissions to objects
-- Permissions for Role_Admin
-- Grant full CRUD permissions on all six tables (manages full operation from supplier to sales)
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Custumer        TO Role_Admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Supplier        TO Role_Admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Vehicle         TO Role_Admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.VRT             TO Role_Admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.NCT             TO Role_Admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.ShipmentOffload TO Role_Admin;

-- Permissions for Role_Procurement
-- Grants read, create, modify access. To manage suppliers and vehicle purchases but not to delete records
-- Manage supplier records, not to delete
GRANT SELECT, INSERT, UPDATE ON dbo.Supplier TO Role_Procurement;
-- Manage vehicle purchasing records, but not delete
GRANT SELECT, INSERT, UPDATE ON dbo.Vehicle TO Role_Procurement;

-- Permissions for Role_Shipping
-- Grants (Grants read, create) access to manage shipment and arrival records, but not to delete records
GRANT SELECT, INSERT, UPDATE ON dbo.ShipmentOffload TO Role_Shipping;
-- Read supplier information only
GRANT SELECT ON dbo.Supplier TO Role_Shipping;
-- Read vehicle information only
GRANT SELECT ON dbo.Vehicle TO Role_Shipping;

-- Permissions for Role_Compliance
-- Grants only view access to contractors for vehicle registration and testing requirements
-- Read VRT records and bookings
GRANT SELECT ON dbo.VRT TO Role_Compliance;
-- Read NCT bookings
GRANT SELECT ON dbo.NCT TO Role_Compliance;
-- Read vehicle information
GRANT SELECT ON dbo.Vehicle TO Role_Compliance;
-- Read supplier information for registeration
GRANT SELECT ON dbo.Supplier TO Role_Compliance;
-- Read AIS Agent declaeration for registeration
GRANT SELECT ON dbo.ShipmentOffLoad TO Role_Compliance;


-- Permissions for Role_Sales
-- Grants CRUD access to manage customers, and read general product info 
-- Manage customer records CRUD access
GRANT SELECT, INSERT, UPDATE ON dbo.Custumer TO Role_Sales;
-- Read vehicle information
GRANT SELECT ON dbo.Vehicle TO Role_Sales;
-- Update only the customer and sale status
-- fields when recording a vehicle sale
GRANT UPDATE (CustID, Status) ON dbo.Vehicle TO Role_Sales;
