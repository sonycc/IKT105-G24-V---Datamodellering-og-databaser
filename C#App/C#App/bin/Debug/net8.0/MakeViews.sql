-- drop all the views in the DB
DROP VIEW IF EXISTS view_A, view_B, view_C, view_D, view_E, view_F, view_G, view_H, view_I, view_J, view_K, view_L, view_M, view_N, view_O, view_P, view_Q, view_R, view_S, view_T;


-- a) The names and phone numbers of the Managers at each office.
CREATE VIEW view_A AS
	SELECT managers.Name, managers.PhoneNr, offices.city AS Office
	FROM managers
	INNER JOIN offices ON managers.ManagerID = offices.OfficeID;


-- b) The names of all female drivers based in the Grimstad office.
CREATE VIEW view_B AS
	SELECT drivers.Name
	FROM drivers
	INNER JOIN offices ON drivers.OfficeID = offices.OfficeID
	WHERE drivers.Gender = 'Female' AND offices.City = 'Grimstad';

-- c) The total number of staff at each office.
CREATE VIEW view_C AS
	SELECT COUNT(StaffID) AS StaffCount, offices.City
	FROM administrativestaff
	INNER JOIN offices ON administrativestaff.OfficeID = offices.OfficeID
	GROUP BY administrativestaff.OfficeID;

-- d) The details of all cars at the Grimstad office.
CREATE VIEW view_D AS
	SELECT cars.*
	FROM cars
	INNER JOIN offices ON cars.OfficeID = offices.OfficeID
	WHERE offices.City = 'Grimstad';

-- e) The total number of PD registered taxis.
CREATE VIEW view_E AS
	SELECT COUNT(carID) AS CarCount
	FROM cars
	WHERE RegNr LIKE 'PD%';
	-- GROUP BY carID;		-- maybe not needed?

-- f) The number of drivers allocated to each car.
CREATE VIEW view_F AS
	SELECT COUNT(DriverID) AS DriverCount, CarID
	FROM carhasdrivers
	GROUP BY CarID;

-- g) The name and number of owners with more than one car.
CREATE VIEW view_G AS
	SELECT carowners.name, carowners.PhoneNr, COUNT(cars.carID) AS CarCount
	FROM carowners
	INNER JOIN cars ON carowners.OwnerID = cars.OwnerID
	GROUP BY carowners.name, carowners.PhoneNr
	HAVING CarCount > 1;


-- h) The full address of all business clients in Grimstad.
CREATE VIEW view_H AS
	SELECT clients.address
	FROM clients
	INNER JOIN offices ON clients.OfficeID = offices.OfficeID
	WHERE offices.City = 'Grimstad' and clients.ClientType = 'Buisness';

-- i) The details of the current contracts with business clients in Grimstad.
CREATE VIEW view_I AS
	SELECT contracts.*
	FROM contracts
	INNER JOIN clients ON contracts.ClientID = clients.ClientID
	INNER JOIN offices ON clients.OfficeID = offices.OfficeID
	WHERE offices.City = 'Grimstad';

-- j) The total number of private clients in each city.
CREATE VIEW view_J AS
	SELECT COUNT(clients.ClientID) AS ClientCount, offices.City
	FROM clients
	INNER JOIN offices ON clients.OfficeID = offices.OfficeID
	WHERE  clients.ClientType = 'Private'
    GROUP BY offices.City; 

-- k) The details of jobs undertaken by a driver on a given day.
CREATE VIEW view_K AS
	SELECT jobs.* 
	FROM jobs
	INNER JOIN drivers ON jobs.DriverID = drivers.DriverID
	WHERE jobs.DriverID = 1 and jobs.PickupDate = '2024-05-13';


-- l) The names of drivers who are over 55 years old.
CREATE VIEW view_L AS
	SELECT Name, TIMESTAMPDIFF(YEAR, Age, CURDATE()) AS Age
	FROM drivers
	HAVING Age > 55;

-- m) The names and numbers of private clients who hired a taxi in November 2020.  Changed this to 2024
CREATE VIEW view_M AS
	SELECT clients.name, clients.Address
	FROM clients
	INNER JOIN jobs ON clients.clientID = jobs.ClientID
	WHERE  clients.ClientType = 'Private'
		and MONTH(jobs.PickupDate) = 11 
        and YEAR(jobs.PickupDate) = 2024
    GROUP BY clients.ClientID;


-- n) The names and addresses of private clients who have hired a car more than three times.
CREATE VIEW view_N AS
	SELECT clients.name, clients.Address, COUNT(jobs.ClientID) AS Taxi_Rides
	FROM clients
	INNER JOIN jobs ON clients.clientID = jobs.ClientID
	WHERE  clients.ClientType = 'Private'
    GROUP BY clients.ClientID
    HAVING Taxi_Rides > 3;	-- >= if it was 'atleast three' instead og 'more than'


-- o) The average number of miles driven during a job.
CREATE VIEW view_O AS
	SELECT AVG(Miles) AS AverageMilage
	FROM jobs;
    	-- maybe unnessesary? as we're averaging the entire table

-- p) The total number of jobs allocated to each car.
CREATE VIEW view_P AS
	SELECT COUNT(JobID) AS Ammount_Of_Jobs, CarID
	FROM jobs
    GROUP BY CarID;

-- q) The total number of jobs allocated to each driver.
CREATE VIEW view_Q AS
	SELECT COUNT(JobID) AS Ammount_Of_Jobs, DriverID
	FROM jobs
    GROUP BY DriverID;

-- r) The total amount charged for each car in November 2020.  Changed this to 2024
CREATE VIEW view_R AS
	SELECT SUM(Charge) AS MoneyMade, CarID
	FROM jobs
	WHERE MONTH(PickupDate) = 11 and YEAR(jobs.PickupDate) = 2024
	GROUP BY CarID;

-- s) The total number of jobs and miles driven for a given contract.
CREATE VIEW view_S AS
	SELECT COUNT(ContractID) AS ammount_Of_Jobs, SUM(Miles) as Distance_Driven, ContractID
	FROM jobs
	WHERE ContractID = 39
	GROUP BY ContractID;

-- t) A list of jobs a particular driver has had for a particular owner, driving a particular business client.
CREATE VIEW view_T AS
	SELECT jobs.*
	FROM jobs
   	INNER JOIN clients ON jobs.clientID = clients.ClientID
	INNER JOIN cars ON jobs.CarID = cars.CarID

	WHERE clients.ClientType = 'Buisness'
		and jobs.DriverID = 1
        and cars.OwnerID = 1
        and clients.ClientID = 49;