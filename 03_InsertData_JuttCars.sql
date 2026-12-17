
--insert fresh records for Customers
INSERT INTO Custumer
    (CustFullName, CustAdd, CustPhoneNo, CustEmail, DateSold)
VALUES
    ('Aoife Murphy',     'Dublin 6, Ireland', '+353 1 555 0101',  'aoife.murphy@example.com',   '2026-11-03'),
    ('Conor Brennan',    'Cork, Ireland',     '+353 21 555 0142', 'conor.brennan@example.com',  '2026-11-09'),
    ('Siobhan O''Neill', 'Galway, Ireland',   '+353 91 555 0177', 'siobhan.oneill@example.com', '2026-11-15'),
    ('Declan Walsh',     'Limerick, Ireland', '+353 61 555 0118', 'declan.walsh@example.com',   '2026-11-22'),
    ('Niamh Kelly',      'Kilkenny, Ireland', '+353 56 555 0163', 'niamh.kelly@example.com',    '2026-11-28');
GO

--insert fresh records for Suppliers
INSERT INTO Supplier
	(SupName, SupEmail, SupPhone, SupAddress)
VALUES
	('SBT',  'SBT@sbt',   '15166410', 'Osaka'),
	('BYe',  'BYe@BYe',   '6464531',  'Kanagawa'),
	('JMc',  'JMc@JMc',   '343643',   'Tokyo'),
	('khan', 'khan@khan', '4643843',  'Yokohama'),
	('jimi', 'jimi@jimi', '5643734',  'Kyoto') -- 5 SUPPLIERS values
GO

--insert fresh records for VRT (registrations)
INSERT INTO VRT 
    (RegNo, BookingDate, VRTAddress, NOx, CO2)
VALUES
    ('08-D-12345', '2026-11-03 09:30:00', 'Dublin 6', 42, 118),
    ('08-D-12346', '2026-11-09 14:15:00', 'Cork', 35, 104),
    ('09-KE-2201', '2026-11-15 11:00:00', 'Galway', 58, 131),
    ('10-LH-7745', '2026-11-22 16:45:00', 'Limerick', 27, 97),
    ('11-WH-3390', '2026-11-28 10:20:00', 'Kilkenny', 49, 122);
GO

--insert fresh records for NCTs - Reg no. match with VRT registration
INSERT INTO NCT 
    (RegNo, BookingDate, [Address])
VALUES
    ('08-D-12345', '2026-11-04 10:00:00', 'NCT Centre, Ballymount'),
    ('08-D-12346', '2026-11-10 13:30:00', 'NCT Centre, Finglas'),
    ('09-KE-2201', '2026-11-16 09:45:00', 'NCT Centre, Coolock'),
    ('10-LH-7745', '2026-11-23 15:00:00', 'NCT Centre, Swords'),
    ('11-WH-3390', '2026-11-29 11:15:00', 'NCT Centre, Blanchardstown');
GO

--insert fresh records for Vehicles - SupID match with Supplier - Reg no. match with VRT registration - CustID match with Customer
INSERT INTO [Vehicle]
    (ChassisNo,          SupID,  RegNo,   CustID, Manufacturer, Model, MilliageKM, FuelType, Tranmission, Colour, Status)
VALUES
    ('JH4TEST00000000001', 1, '08-D-12345', 1,  'Toyota',  'Aqua',     85000,   'Hybrid', 'Automatic',  'White',  'Sold'), -- SupID & CustID -> Idenitity Scope() generates them automatically, starting at the seed (usually 1) and counting up
    ('JH4TEST00000000002', 2, '08-D-12346', 2,  'Honda',   'Fit',      100000,  'Hybrid', 'Automatic',  'Black',  'Sold'),
    ('JH4TEST00000000003', 3, '09-KE-2201', 3,  'Audi',    'A1',       35000,   'Petrol', 'Automatic',  'Silver', 'Sold'),
    ('JH4TEST00000000004', 4, '10-LH-7745', 4,  'BMW',     '5 Series', 45000,   'Petrol', 'Automatic',  'Silver', 'Sold'),
    ('JH4TEST00000000005', 5, '11-WH-3390', 5,  'VW',      'Golf',     25000,   'Petrol', 'Automatic',  'Silver', 'Sold');
GO

--insert fresh records for ShipmentOffload - chassis no. match Vehicle [fk]
INSERT INTO ShipmentOffload 
    (CompanyName, ChassisNo, AgentID, TranComName, VesselName, DateOfArrival)
VALUES
    ('Wallenius Wilhelmsen',       'JH4TEST00000000001', 101, 'Irish Freight Services', 'MV Celtic Star',   '2026-11-05 08:00:00'),
    ('Höegh Autoliners',           'JH4TEST00000000002', 102, 'Dublin Port Logistics',  'MV Harbour Queen', '2026-11-12 07:30:00'),
    ('Grimaldi Lines',             'JH4TEST00000000003', 103, 'Emerald Transport Co.',  'MV Irish Sea',     '2026-11-18 09:15:00'),
    ('Hapag-Lloyd',                'JH4TEST00000000004', 104, 'Western Cargo Ltd',      'MV Atlantic Dawn', '2026-11-25 06:45:00'),
    ('Mediterranean Shipping Co.', 'JH4TEST00000000005', 105, 'Southern Haulage Group', 'MV Lough Swift',   '2026-11-30 10:00:00');
GO
