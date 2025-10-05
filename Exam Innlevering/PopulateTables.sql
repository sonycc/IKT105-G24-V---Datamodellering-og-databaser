/* ---------------------------------------------------- */
/* Populate Tables with Sample Data                     */
/* ---------------------------------------------------- */



-- Drop the stored procedures if any of them already exists
DROP PROCEDURE IF EXISTS InsertRandomStaff;
DROP PROCEDURE IF EXISTS InsertRandomCarHasDrivers;
DROP PROCEDURE IF EXISTS InsertRandomCarOwners;
DROP PROCEDURE IF EXISTS InsertRandomCars;
DROP PROCEDURE IF EXISTS InsertRandomContracts;
DROP PROCEDURE IF EXISTS InsertRandomDrivers;
DROP PROCEDURE IF EXISTS InsertRandomJobs;
DROP PROCEDURE IF EXISTS InsertManagers;
DROP PROCEDURE IF EXISTS InsertOffices;
DROP PROCEDURE IF EXISTS InsertRandomClients;




-- Create a stored procedure to insert random staff records

CREATE PROCEDURE InsertRandomStaff(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;

    DECLARE first_name VARCHAR(25);
    DECLARE last_name VARCHAR(25);
    DECLARE job_title VARCHAR(50);
    DECLARE birth_date DATE;
    DECLARE gender VARCHAR(10);
    DECLARE phone_nr VARCHAR(15);
    DECLARE office_id INT;

    WHILE i <= num_records DO
        -- Generate random first and last names
        SET first_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Anna'
            WHEN 1 THEN 'Bjørn'
            WHEN 2 THEN 'Cecilie'
            WHEN 3 THEN 'Daniel'
            WHEN 4 THEN 'Erika'
            WHEN 5 THEN 'Frank'
            WHEN 6 THEN 'Gina'
            WHEN 7 THEN 'Henrick'
            WHEN 8 THEN 'Ingvild'
            ELSE 'Jonas'
        END;
        
        SET last_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Kringle'
            WHEN 1 THEN 'Lange'
            WHEN 2 THEN 'Munster'
            WHEN 3 THEN 'Nille'
            WHEN 4 THEN 'Olsen'
            WHEN 5 THEN 'Prusti'
            WHEN 6 THEN 'Qure'
            WHEN 7 THEN 'Rimmi'
            WHEN 8 THEN 'Sture'
            ELSE 'Tønnesen'
        END;

        -- Generate random job title
        SET job_title = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Secretary'
			WHEN 1 THEN 'Receptionist'
            WHEN 2 THEN 'HR Manager'
            WHEN 3 THEN 'HR Assistant'
            WHEN 4 THEN 'Accountant'
            WHEN 5 THEN 'Janitor'
            WHEN 6 THEN 'IT Manager'
            WHEN 7 THEN 'IT Assistant'
            WHEN 8 THEN 'Clerk'
            ELSE 'Security'
        END;

        -- Generate random birth date from 1960 -> (today -18 years)
		SET birth_date = DATE_ADD('1960-01-01', INTERVAL FLOOR(RAND() * (YEAR(CURRENT_DATE()) - 1960 - 18) ) YEAR) + INTERVAL FLOOR(RAND() * 365) DAY;

        -- Generate random gender
        SET gender = CASE FLOOR(RAND() * 2)
            WHEN 0 THEN 'Male'
            ELSE 'Female'
        END;

        -- Generate random phone number, starting on some popular digits. This CAN in theory make duplicate phone numbers, but it don't matter for this demo
        SET phone_nr = CASE WHEN RAND() > 0.2 THEN 
            CONCAT(
                CASE FLOOR(RAND() * 6)
                    WHEN 0 THEN '98'
                    WHEN 1 THEN '97'
                    WHEN 2 THEN '45'
                    WHEN 3 THEN '46'
                    WHEN 4 THEN '47'
                    ELSE '55'
                END,
                LPAD(FLOOR(RAND() * 1000000), 6, '0')
            )
        ELSE NULL END;

        -- Generate random office IDs form the 10 we have
        SET office_id = FLOOR(RAND() * 10) + 1;

        -- Insert the generated record into AdministrativeStaff table
        INSERT INTO AdministrativeStaff (Name, JobTitle, Age, Gender, PhoneNr, OfficeID)
        VALUES (CONCAT(first_name, ' ', last_name), job_title, birth_date, gender, phone_nr, office_id);

        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;




-- Create a stored procedure to insert random 'car has driver' records

CREATE PROCEDURE InsertRandomCarHasDrivers(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;


    DECLARE driver_count INT;
    DECLARE car_count INT;
    DECLARE driver_id_exists INT;
    DECLARE car_id_exists INT;
    DECLARE driver_id INT;
    DECLARE car_id INT;

    -- Get the number of rows in the Drivers and Cars tables
    SELECT COUNT(*) INTO driver_count FROM Drivers;
    SELECT COUNT(*) INTO car_count FROM Cars;

    WHILE i <= num_records DO
        -- Generate random driver ID and car ID (overboard but this procedure was boring looking so i added some lines
        SET driver_id = FLOOR(RAND() * driver_count) + 1;
        SET car_id = FLOOR(RAND() * car_count) + 1;

        -- Check if the generated driver ID exists in the Drivers table (always true in this demo)
        SELECT COUNT(*) INTO driver_id_exists FROM Drivers WHERE DriverID = driver_id;

        -- Check if the generated car ID exists in the Cars table (always true in this demo)
        SELECT COUNT(*) INTO car_id_exists FROM Cars WHERE CarID = car_id;

        -- Insert the record if both IDs exist
        IF driver_id_exists > 0 AND car_id_exists > 0 THEN
            INSERT INTO CarHasDrivers (DriverID, CarID)
            VALUES (driver_id, car_id);
            
            -- Increment counter
            SET i = i + 1;
        END IF;
    END WHILE;
END;








-- Create a stored procedure to insert random 'car owner' records


CREATE PROCEDURE InsertRandomCarOwners(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;

    DECLARE first_name VARCHAR(25);
    DECLARE last_name VARCHAR(25);
    DECLARE car_count INT;
    DECLARE phone_nr VARCHAR(15);
    DECLARE birth_date DATE;
    DECLARE driver_id INT;
    DECLARE office_id INT;
    DECLARE gender VARCHAR(10);


    WHILE i <= num_records DO
        -- Generate random first and last names as before
        SET first_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Anna'
            WHEN 1 THEN 'Bjørn'
            WHEN 2 THEN 'Cecilie'
            WHEN 3 THEN 'Daniel'
            WHEN 4 THEN 'Erika'
            WHEN 5 THEN 'Frank'
            WHEN 6 THEN 'Gina'
            WHEN 7 THEN 'Henrick'
            WHEN 8 THEN 'Ingvild'
            ELSE 'Jonas'
        END;
        
        SET last_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Kringle'
            WHEN 1 THEN 'Lange'
            WHEN 2 THEN 'Munster'
            WHEN 3 THEN 'Nille'
            WHEN 4 THEN 'Olsen'
            WHEN 5 THEN 'Prusti'
            WHEN 6 THEN 'Qure'
            WHEN 7 THEN 'Rimmi'
            WHEN 8 THEN 'Sture'
            ELSE 'Tønnesen'
        END;

        -- Generate random phone number as before
        SET phone_nr = CONCAT(
            CASE FLOOR(RAND() * 6)
                WHEN 0 THEN '98'
                WHEN 1 THEN '97'
                WHEN 2 THEN '45'
                WHEN 3 THEN '46'
                WHEN 4 THEN '47'
                ELSE '55'
            END,
            LPAD(FLOOR(RAND() * 10000000), 7, '0')
        );

        -- Generate random age as before
		SET birth_date = DATE_ADD('1960-01-01', INTERVAL FLOOR(RAND() * (YEAR(CURRENT_DATE()) - 1960 - 18) ) YEAR) + INTERVAL FLOOR(RAND() * 365) DAY;

        -- Generate random gender
        SET gender = CASE FLOOR(RAND() * 2)
            WHEN 0 THEN 'Male'
            ELSE 'Female'
        END;

        -- Generate random driver ID
        SET driver_id = FLOOR(RAND() * 100) + 1;

        -- Generate random office ID
        SET office_id = FLOOR(RAND() * 10) + 1;

        -- Insert the generated record into CarOwners table
        INSERT INTO carowners (Name, PhoneNr, Age, Gender, DriverID, OfficeID)
        VALUES (CONCAT(first_name, phone_nr, last_name), phone_nr, birth_date, gender, driver_id, office_id);

        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;





-- Create a stored procedure to insert random car records



CREATE PROCEDURE InsertRandomCars(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE owner_id INT;
    DECLARE office_id INT;
    DECLARE reg_nr  VARCHAR(50);
    DECLARE car_model  VARCHAR(50);
    DECLARE model_year  YEAR;

    WHILE i <= num_records DO
        -- Generate random owner ID and office ID
        SET owner_id = FLOOR(RAND() * 100) + 1; -- Random ID from 1 to 100
        SET office_id = FLOOR(RAND() * 10) + 1; -- Random ID from 1 to 10

        -- Generate random registration number and car model
        SET reg_nr = CONCAT(
            CHAR(FLOOR(RAND() * 26) + 65), CHAR(FLOOR(RAND() * 26) + 65),
            LPAD(FLOOR(RAND() * 100000), 5, '0')
        );
        
        SET car_model = CASE FLOOR(RAND() * 5)
            WHEN 0 THEN 'Volvo XC90'
            WHEN 1 THEN 'Tesla Model 3'
            WHEN 2 THEN 'Toyota Corolla'
            WHEN 3 THEN 'Volkswagen Golf'
            ELSE 'Audi A4'
        END;
        
        -- set a carmodel date from 1980 till now
        SET model_year = 1980 + FLOOR(RAND() * (YEAR(CURRENT_DATE) - 1980 + 1));		
        
        -- Insert the generated record into Cars table
        INSERT INTO Cars (RegNr, CarModel, ModelYear, OwnerID, OfficeID)
        VALUES (reg_nr, car_model, model_year, owner_id, office_id);

        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;






-- Create a stored procedure to insert random client records

CREATE PROCEDURE InsertRandomClients(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;

    DECLARE first_name VARCHAR(25);
    DECLARE last_name VARCHAR(25);
    DECLARE phone_nr VARCHAR(20);
    DECLARE address VARCHAR(100);
    DECLARE birth_date VARCHAR(20);
    DECLARE gender VARCHAR(10);
    DECLARE office_id INT;
    DECLARE client_type VARCHAR(15);


    WHILE i <= num_records DO
        -- Generate random first and last names as before
        SET first_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Anna'
            WHEN 1 THEN 'Bjørn'
            WHEN 2 THEN 'Cecilie'
            WHEN 3 THEN 'Daniel'
            WHEN 4 THEN 'Erika'
            WHEN 5 THEN 'Frank'
            WHEN 6 THEN 'Gina'
            WHEN 7 THEN 'Henrick'
            WHEN 8 THEN 'Ingvild'
            ELSE 'Jonas'
        END;
        
        SET last_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Kringle'
            WHEN 1 THEN 'Lange'
            WHEN 2 THEN 'Munster'
            WHEN 3 THEN 'Nille'
            WHEN 4 THEN 'Olsen'
            WHEN 5 THEN 'Prusti'
            WHEN 6 THEN 'Qure'
            WHEN 7 THEN 'Rimmi'
            WHEN 8 THEN 'Sture'
            ELSE 'Tønnesen'
        END;

        -- Generate random phone number as before
        SET phone_nr = CONCAT(
            CASE FLOOR(RAND() * 6)
                WHEN 0 THEN '98'
                WHEN 1 THEN '97'
                WHEN 2 THEN '45'
                WHEN 3 THEN '46'
                WHEN 4 THEN '47'
                ELSE '55'
            END,
            LPAD(FLOOR(RAND() * 10000000), 7, '0')
        );

        -- Generate random adsress
		SET address = CONCAT(first_name, ' Street, ', last_name, ' City, ', FLOOR(RAND() * 1000) + 1);

        -- Generate random birth date
		SET birth_date = DATE_ADD('1960-01-01', INTERVAL FLOOR(RAND() * (YEAR(CURRENT_DATE()) - 1960 - 18) ) YEAR) + INTERVAL FLOOR(RAND() * 365) DAY;

        -- Generate random gender
        SET gender = CASE FLOOR(RAND() * 2)
            WHEN 0 THEN 'Male'
            ELSE 'Female'
        END;

        -- Generate random office ID
        SET office_id = FLOOR(RAND() * 10) + 1;

        -- Generate random client type
        SET client_type = CASE FLOOR(RAND() * 2)
            WHEN 0 THEN 'Private'
            ELSE 'Buisness'
        END;

        -- Insert the generated record into Clients table
        INSERT INTO Clients (ClientType, Name, PhoneNr, Address, Age, Gender, OfficeID)
        VALUES (client_type, CONCAT(first_name, ' ', last_name), phone_nr, address, birth_date, gender, office_id);



        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;






-- Create a stored procedure to insert random contract records

CREATE PROCEDURE InsertRandomContracts(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;

    DECLARE start_date DATE;
    DECLARE end_date DATE;
    DECLARE fixed_fee INT;  -- should be float
    DECLARE number_of_jobs INT;
    DECLARE client_id INT;


    WHILE i <= num_records DO
        -- Generate random sart date between 2024-01-01 and 2024-12-31
        SET start_date = DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND() * 365) DAY);

        -- Generate random end date from the start date
        IF FLOOR(RAND() * 2) = 1 THEN
            SET end_date = DATE_ADD(start_date, INTERVAL FLOOR(RAND() * (365 - DATEDIFF(start_date, '2024-01-01'))) DAY);
        ELSE
            SET end_date = '9999-12-31';		-- can have infinite end date, so that it will end once the ammount of jobs is up
        END IF;

        -- Generate random fixed fee
        SET fixed_fee = FLOOR(RAND() * 14001) + 100; -- Setting a fixed fee range from 1000 to 15000

        -- Generate random number of jobs or null
        IF FLOOR(RAND() * 2) = 1 THEN
            SET number_of_jobs = FLOOR(RAND() * 100) + 1; -- Jobs ranges from 1 to 100
        ELSE
            SET number_of_jobs = NULL;		-- can have infinite jobs so that the end date stops the contract
        END IF;
        
		-- There deffinelty exist scenarios where both end date and number of jobs are set to inf, in these situations a contract will not end unless manually ended by the company.
        -- Generate random client ID
        SET client_id = FLOOR(RAND() * 100) + 1; -- Assuming client IDs range from 1 to 10
        -- too lazy to put in the "check if the ID is a business client in tbl_client"

        -- Insert the generated record into Contracts table
        INSERT INTO Contracts (StartDate, EndDate, FixedFee, `NumberOf Jobs`, ClientID)
        VALUES (start_date, end_date, fixed_fee, number_of_jobs, client_id);

        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;





-- Create a stored procedure to insert random driver records


CREATE PROCEDURE InsertRandomDrivers(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    
    DECLARE first_name VARCHAR(25);
    DECLARE last_name VARCHAR(25);
    DECLARE phone_nr VARCHAR(20);
    DECLARE license_nr BIGINT;
    DECLARE birth_date VARCHAR(20);
    DECLARE gender VARCHAR(10);
    DECLARE driver_has_cars_id INT;
    DECLARE office_id INT;


    WHILE i <= num_records DO
        -- Generate random first and last names as before
        SET first_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Anna'
            WHEN 1 THEN 'Bjørn'
            WHEN 2 THEN 'Cecilie'
            WHEN 3 THEN 'Daniel'
            WHEN 4 THEN 'Erika'
            WHEN 5 THEN 'Frank'
            WHEN 6 THEN 'Gina'
            WHEN 7 THEN 'Henrick'
            WHEN 8 THEN 'Ingvild'
            ELSE 'Jonas'
        END;
        
        SET last_name = CASE FLOOR(RAND() * 10)
            WHEN 0 THEN 'Kringle'
            WHEN 1 THEN 'Lange'
            WHEN 2 THEN 'Munster'
            WHEN 3 THEN 'Nille'
            WHEN 4 THEN 'Olsen'
            WHEN 5 THEN 'Prusti'
            WHEN 6 THEN 'Qure'
            WHEN 7 THEN 'Rimmi'
            WHEN 8 THEN 'Sture'
            ELSE 'Tønnesen'
        END;

        -- Generate random phone number as before
        SET phone_nr = CONCAT(
            CASE FLOOR(RAND() * 6)
                WHEN 0 THEN '98'
                WHEN 1 THEN '97'
                WHEN 2 THEN '45'
                WHEN 3 THEN '46'
                WHEN 4 THEN '47'
                ELSE '55'
            END,
            LPAD(FLOOR(RAND() * 10000000), 7, '0')
        );

        -- Generate random license number
        SET license_nr = LPAD(FLOOR(RAND() * 100000000000), 11, '0'); -- License number is 11 digits long

        -- Generate random birth date
		SET birth_date = DATE_ADD('1960-01-01', INTERVAL FLOOR(RAND() * (YEAR(CURRENT_DATE()) - 1960 - 18) ) YEAR) + INTERVAL FLOOR(RAND() * 365) DAY;

        -- Generate random gender
        SET gender = CASE FLOOR(RAND() * 2)
            WHEN 0 THEN 'Male'
            ELSE 'Female'
        END;

        -- Generate random driver has cars ID
        SET driver_has_cars_id = FLOOR(RAND() * 100) + 1;

        -- Generate random office ID
        SET office_id = FLOOR(RAND() * 10) + 1;

        -- Insert the generated record into Drivers table
        INSERT INTO Drivers (Name, PhoneNr, LicenseNr, Age, Gender, DriverHasCarsID, OfficeID)
        VALUES (CONCAT(first_name, ' ', last_name), phone_nr, license_nr, birth_date, gender, driver_has_cars_id, office_id);

        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;






-- Create a stored procedure to insert random job records

CREATE PROCEDURE InsertRandomJobs(IN num_records INT)
BEGIN
    DECLARE i INT DEFAULT 1;
        
    DECLARE pickup_date DATE;
    DECLARE pickup_time TIME;
    DECLARE pickup_address VARCHAR(100);
    DECLARE failure_reason_code INT;
    DECLARE failure_reason VARCHAR(50);
    DECLARE charge INT; -- supposed to be float
    DECLARE miles INT; -- supposed to be float
    DECLARE dropoff_address VARCHAR(100);
    DECLARE car_id INT;
    DECLARE driver_id INT;
    DECLARE client_id INT;
    DECLARE contract_id INT;
    DECLARE client_type VARCHAR(15);
    DECLARE fixed_fee INT; -- supposed to be float


    WHILE i <= num_records DO
        -- Generate random pickup date between 2024-05-10 and 2024-05-19
        SET pickup_date = DATE_ADD('2024-05-10', INTERVAL FLOOR(RAND() * 10) DAY);

        -- Generate random pickup time
        SET pickup_time = SEC_TO_TIME(FLOOR(RAND() * 86400));

        -- Generate random pickup address
        SET pickup_address = CASE FLOOR(RAND() * 3)
            WHEN 0 THEN 'Oslo'
            WHEN 1 THEN 'Bergen'
            ELSE 'Trondheim'
        END;

        -- Generate random failure reason
        -- doing some roleplayed policies of what happens when there are failures.
        SET failure_reason_code = FLOOR(RAND() * 4);
        CASE failure_reason_code
            WHEN 0 THEN -- Late arrival
                SET failure_reason = 'Late arrival';
                SET charge = (FLOOR(RAND() * 500) + 1300) / 2;  -- Half the charge
                SET miles = FLOOR(RAND() * 300) + 400;          -- Regular distance
            WHEN 1 THEN -- Car breakdown
                SET failure_reason = 'Car breakdown';
                SET charge = NULL;                              -- Null the charge
                SET miles = (FLOOR(RAND() * 300) + 400) / 2;    -- Half the distance
            WHEN 2 THEN  -- NOSHOW
                SET failure_reason = 'NOSHOW';
                SET charge = (FLOOR(RAND() * 500) + 1300) / 2;  -- Half the charge
                SET miles = NULL;                               -- Null the distance
            ELSE -- normal without charge
                SET failure_reason = NULL;
                SET charge = FLOOR(RAND() * 1000) + 1300;       -- Assuming charge ranges from 1300 to 2299
                SET miles = FLOOR(RAND() * 300) + 400;          -- Assuming miles range from 400 to 699
        END CASE;

		-- Generate random dropoff address or null
        IF FLOOR(RAND() * 3) = 1 THEN
            SET dropoff_address = CASE FLOOR(RAND() * 3)
                WHEN 0 THEN 'Bergen'
                WHEN 1 THEN 'Stavanger'
                ELSE NULL
            END;
        ELSE
            SET dropoff_address = NULL;
        END IF;

        -- Generate random car ID
        SET car_id = FLOOR(RAND() * 100) + 1;

        -- Generate random driver ID
        SET driver_id = FLOOR(RAND() * 100) + 1;

        -- Generate random client ID
        SET client_id = FLOOR(RAND() * 100) + 1;

        -- Check if the client is private
        SET contract_id = (FLOOR(RAND() * 500)+1);
        SELECT ClientType INTO client_type FROM Clients WHERE ClientID = client_id;
        IF client_type = 'Private' THEN
            SET contract_id = NULL; -- Set contract ID to NULL for private clients
        ELSE
            -- Generate random contract ID
            SET contract_id = FLOOR(RAND() * 100) + 1; -- Set contract ID for Buisness clients
            
            -- Set charge based on fixed fee from contract
            SELECT FixedFee INTO fixed_fee FROM Contracts WHERE ContractID = contract_id;
            SET charge = fixed_fee;
        END IF;

        -- Insert the generated record into Jobs table
        INSERT INTO Jobs (PickupDate, PickupTime, PickupAddress, DropoffAddress, FailureReason, Miles, Charge, CarID, DriverID, ClientID, ContractID)
        VALUES (pickup_date, pickup_time, pickup_address, dropoff_address, failure_reason, miles, charge, car_id, driver_id, client_id, contract_id);

        -- Increment counter
        SET i = i + 1;
    END WHILE;
END;








CREATE PROCEDURE InsertManagers()
BEGIN
    INSERT INTO `Managers` (ManagerID, Name, Age, PhoneNr, Gender)
    VALUES
    (1, 'Henrik Ibsen', '1828-03-20', '123456789', 'Male'),
    (2, 'Christian Magnus Falsen', '1782-09-25', '234567890', 'Male'),
    (3, 'Herman Wedel Jarlsberg', '1779-09-21', '345678901', 'Male'),
    (4, 'Kong Haakon 7.', '1872-08-03', '456789012', 'Male'),
    (5, 'C.J. Hambro', '1885-01-05', '567890123', 'Male'),
    (6, 'Martin Tranmæl', '1879-06-27', '678901234', 'Male'),
    (7, 'Fredrikke Qvam', '1843-05-31', '789012345', 'Female'),
    (8, 'Henrik Wergeland', '1808-06-17', '890123456', 'Male'),
    (9, 'Fridtjof Nansen', '1861-10-10', '901234567', 'Male'),
    (10, 'Camilla Collett', '1813-01-23', '012345678', 'Female');
END;






CREATE PROCEDURE InsertOffices()
BEGIN
    INSERT INTO `Offices` (OfficeID, City, Address, PhoneNr)
    VALUES
    (1, 'Grimstad', 'Arendalsveien 23', 981684331),
    (2, 'Oslo', 'Rådhusplassen 1', 987654321),
    (3, 'Bergen', 'Rådhusgaten 10', 987654322),
    (4, 'Trondheim', 'Munkegata 1', 987654323),
    (5, 'Stavanger', 'Øvre Kleivegate 14', 987654324),
    (6, 'Arendal', 'Rådhusgaten 10', NULL),
    (7, 'Tromsø', 'Rådhusgata 2', 987654326),
    (8, 'Kristiansand', 'Rådhusgata 28', 987654327),
    (9, 'Fredrikstad', 'Nygaardsgata 14 ', 987654328),
    (10, 'Sarpsborg', 'Glengsgata 38', 981674228);
END;




CALL InsertRandomStaff(100);
CALL InsertRandomCarOwners(100);
CALL InsertRandomCars(100);
CALL InsertRandomContracts(100);
CALL InsertRandomDrivers(100);
CALL InsertManagers();
CALL InsertOffices();

CALL InsertRandomJobs(100);

CALL InsertRandomClients(100); -- Need offices
CALL InsertRandomCarHasDrivers(100); -- Need drivers and cars



-- Some manual table inserting so that all the views work propperly in the C# Interface
    
    -- For E
    INSERT INTO Cars (RegNr, CarModel, OwnerID, OfficeID, ModelYear)
    VALUES
    ('PD45673', 'Tucano', 1, 3, '1999'),
    ('PD23124', 'Astra', 21, 4, '2007');

    INSERT INTO Jobs (PickupDate, PickupTime, PickupAddress, DropoffAddress, FailureReason, Miles, Charge, CarID, DriverID, ClientID, ContractID)
    VALUES
    -- For K, S
    ('2024-05-13', '06:50:15', 'Bergen', null, 'Late arrival', 622, 5114, 15, 1, 46, 39),
    ('2024-05-13', '06:50:15', 'Stavanger', null, 'Late arrival', 642, 6194, 61, 1, 46, 39),
    -- For M, R, S
    ('2024-11-13', '06:50:15', 'Bergen', null, 'Late arrival', 622, 5114, 15, 1, 46, 39),
    ('2024-11-13', '06:50:15', 'Stavanger', null, 'Late arrival', 642, 6194, 61, 1, 47, 39),
    -- For T
    ('2024-11-13', '06:50:15', 'Bergen', null, 'Late arrival', 622, 5114, 15, 1, 48, 39),
    ('2024-11-13', '06:50:15', 'Stavanger', null, 'Late arrival', 642, 6194, 61, 1, 49, 39);

    -- need private customer for M
    UPDATE Clients SET ClientType = 'Private' WHERE ClientID = 46;
    UPDATE Clients SET ClientType = 'Private' WHERE ClientID = 47;

    -- need Buisness customer for T
    UPDATE Clients SET ClientType = 'Buisness' WHERE ClientID = 48;
    UPDATE Clients SET ClientType = 'Buisness' WHERE ClientID = 49;

    -- needed for T
    UPDATE Cars SET OwnerID = 1 WHERE CarID = 61;

