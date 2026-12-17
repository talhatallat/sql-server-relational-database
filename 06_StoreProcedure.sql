/*
** Date Created: 13 Dec 2026
** Created by: Talha Tallat
*/

/**** Create store procedure ****/
create proc VechicleSoldTo
@Reg varchar(15) -- this is an input variable
AS
if exists(select 1 from Vehicle where RegNo = @Reg and Status = 'Sold')
begin
	select 
		   RegNo as RegisterationNo,
		   Manufacturer,
		   Status,
		   CONVERT(varchar(10), DateSold, 103) as DateSold, -- format date (dd/mm/yyyy), by using style 103
		   CustFullName as CustomerName
	from Vehicle
	inner join Custumer
		on Vehicle.CustID = Custumer.CustID 
	where RegNo = @Reg;
end
else
	print 'This vehicle is not marked as sold, or does not exist'
go

--run the proc
Exec VechicleSoldTo '08-D-12345' -- sold, shows details
go
--run the proc
Exec VechicleSoldTo '08-D-12346'  -- not sold or not in the table, shows the message
go


/**** USING PROCS TO INSERT *****/
-- Insert into Supplier Table
create proc InsertSupplier
@SupName varchar(50)
AS
Begin Try
	insert into Supplier(SupName)
	values (@SupName);

	select SCOPE_IDENTITY() as NewSupID; -- the ID SQL Server just generated
End Try
Begin Catch
	select ERROR_PROCEDURE() as ErrProc,
			ERROR_LINE() as ErrLine,
			ERROR_MESSAGE() as ErrMsg,
			ERROR_NUMBER() as ErrNum;
End Catch
go

exec InsertSupplier 'Dublin Motors' -- this name with new supplier id 6
exec InsertSupplier 'Cork Cars' -- this name with new supplier id 7
exec InsertSupplier 'Galway Auto' -- this name with new supplier id 8
go
select * from Supplier
go

/**** USING PROCS TO INSERT *****/
-- Insert into Vehicle Table
create proc InsertVehicle
@ChassisNo varchar(20),
@SupID int, -- must already exist in Supplier
@Manufacturer varchar(50),
@Model varchar(30),
@Status varchar(10)
AS
Begin Try
	insert into Vehicle(ChassisNo, SupID, Manufacturer, Model, Status)
	values (@ChassisNo, @SupID, @Manufacturer, @Model, @Status);
End Try
Begin Catch
	select ERROR_PROCEDURE() as ErrProc,
			ERROR_LINE() as ErrLine,
			ERROR_MESSAGE() as ErrMsg,
			ERROR_NUMBER() as ErrNum;
End Catch
go

--valid: created SupID 6 in the Supplier table in previous insert!!!
exec InsertVehicle 'CH-00000010', 6, 'Ford', 'Focus', 'Available'
go
--valid: created SupID 7 in the Supplier table in the previous insert!!! 
exec InsertVehicle 'CH-00000011', 7, 'Toyota', 'Prius', 'Available'
go

select * from Vehicle where ChassisNo in ('CH-00000010', 'CH-00000011')
go


/**** USING PROCS TO Delete Vehicle *****/
create proc DelVehicle
@ChassisNo varchar(20) -- PK param, as it's a delete proc
AS
Begin Try
	delete from Vehicle
	where ChassisNo = @ChassisNo;

	if @@ROWCOUNT = 0
		throw 50001, 'Invalid value: no vehicle with that chassis number', 1;
End Try
Begin Catch
	select ERROR_PROCEDURE() as ErrProc,
			ERROR_LINE() as ErrLine,
			ERROR_MESSAGE() as ErrMsg,
			ERROR_NUMBER() as ErrNum;
End Catch
go

--check, then delete one that exists
select ChassisNo, SupID, Manufacturer, Model, Status, RegNo, CustID from Vehicle
go

--chassis number that doesn't exist: should go to the CATCH block
--exec DelVehicle 'CH-99999999'
--go

exec DelVehicle 'CH-00000011' -- deleting this vehicle with this chassis no.
go

select ChassisNo, SupID, Manufacturer, Model, Status, RegNo, CustID from Vehicle
go


/**** USING PROCS TO Search with NON-Clustered Index *****/
create proc GetVehiclesByManufacturer
@Manufacturer varchar(50) -- searched column, covered by IX_Vehicle_Manufacturer
AS
if exists(select 1 from Vehicle where Manufacturer = @Manufacturer)
begin
	select ChassisNo,
			RegNo as RegisterationNo,
			Model,
			Status
	from Vehicle
	where Manufacturer = @Manufacturer;
end
else
	print 'No vehicles found for this manufacturer'
go

exec GetVehiclesByManufacturer 'Ford' -- filters by Ford manufacturer, shows its chassis no, reg no, model, status
go
exec GetVehiclesByManufacturer 'Nonexistent Make' -- doesn’t exist, prints out No Vehicles found for this manufacturer
go
