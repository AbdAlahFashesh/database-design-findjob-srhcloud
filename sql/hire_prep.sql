CREATE TABLE outlet (
    outletno   VARCHAR(4)  PRIMARY KEY,
    outlettype VARCHAR(10),
    telno      VARCHAR(20),
    street     VARCHAR(50),
    city       VARCHAR(30),
    postcode   VARCHAR(10)
);



CREATE TABLE staff (
    staffno    VARCHAR(5)  PRIMARY KEY,
    fname      VARCHAR(30),
    lname      VARCHAR(30),
    DoB        DATE,
    salary     DECIMAL,
    outletno   VARCHAR(4)  REFERENCES outlet(outletno)
);


CREATE TABLE client (
    clientno   VARCHAR(5)  PRIMARY KEY, 
    clienttype VARCHAR(10) CHECK (clienttype IN ('Personal','Business')),
    telno      VARCHAR(20),
    clientaddress    VARCHAR(80)
);

CREATE TABLE personalclient (                
    clientno   VARCHAR(5)  PRIMARY KEY REFERENCES client(clientno),
    fname      VARCHAR(30),
    DoB        DATE,
    lname      VARCHAR(30),
    licenceno  VARCHAR(20)                
);

CREATE TABLE businessclient (            
    clientno     VARCHAR(5) PRIMARY KEY REFERENCES client(clientno),
    companyname  VARCHAR(50),
    fax          VARCHAR(20),
    businesstype VARCHAR(30)               
);

CREATE TABLE vehicle (
    vehicleno  VARCHAR(6)  PRIMARY KEY,
    make       VARCHAR(30),
    model      VARCHAR(30),
    enginesize VARCHAR(10),             
    mileage    INTEGER,
    mot        DATE,
    daily_rate DECIMAL,
    capacity   DECIMAL,
    outletno   VARCHAR(4)  REFERENCES outlet(outletno)
);


CREATE TABLE hire (
    hireno        VARCHAR(6) PRIMARY KEY,
    startdate     DATE,
    enddate       DATE,
    mileagebefore INTEGER,
    mileageafter  INTEGER,
    clientno      VARCHAR(5) REFERENCES client(clientno),
    vehicleno     VARCHAR(6) REFERENCES vehicle(vehicleno)                 
);

CREATE TABLE faultreport (
    faultno    VARCHAR(6),
    hireno     VARCHAR(6)  REFERENCES hire(hireno),
    staffno    VARCHAR(5)  REFERENCES staff(staffno),
    datecheck  DATE,
    milage     INTEGER,
    PRIMARY KEY (faultno, hireno, staffno)
);


CREATE TABLE manager (
    staffno    VARCHAR(5) REFERENCES staff(staffno),
    outletno   VARCHAR(4) REFERENCES outlet(outletno)
);












/* =====================================================================
   2) POPULATE
   ===================================================================== */
 
INSERT INTO outlet (outletno, outlettype, telno, street, city, postcode) VALUES
    ('OU01','Branch','069-555-100' ,'12 Zeil'         ,'Frankfurt','60313'),
    ('OU02','Branch','0141-555-200','5 Sauchiehall St','Glasgow'  ,'G2 3AT'),
    ('OU03','Branch','020-555-300' ,'10 Oxford St'    ,'London'   ,'W1D 1BS');
 
INSERT INTO staff (staffno, fname, lname, DoB, salary, outletno) VALUES
    ('ST01','John' ,'Smith', DATE '1980-05-12', 45000, 'OU01'),
    ('ST02','Mary' ,'Jones', DATE '1990-07-23', 32000, 'OU02'),
    ('ST03','Peter','Brown', DATE '1985-02-02', 38000, 'OU03'),
    ('ST04','Anna' ,'Klein', DATE '1992-11-30', 30000, 'OU01');
 
INSERT INTO client (clientno, clienttype, telno, clientaddress) VALUES
    ('CL01','Personal','0207-111-1111','1 Baker St, London'),
    ('CL02','Personal','0141-222-2222','2 High St, Glasgow'),
    ('CL03','Business','069-333-3333' ,'3 Hauptstr, Frankfurt'),
    ('CL04','Business','020-444-4444' ,'4 King St, London'),
    ('CL05','Personal','069-555-5555' ,'5 Berger Str, Frankfurt');
 
INSERT INTO personalclient (clientno, fname, DoB, lname, licenceno) VALUES
    ('CL01','Alice', DATE '1988-03-15','Walker','LIC-AW-001'),
    ('CL02','Bob'  , DATE '1979-09-09','Taylor','LIC-BT-002'),
    ('CL05','Clara', DATE '1995-12-01','Meyer' ,'LIC-CM-005');
 
INSERT INTO businessclient (clientno, companyname, fax, businesstype) VALUES
    ('CL03','BuildIt GmbH' ,'069-333-3334','Construction'),
    ('CL04','SoftWorks Ltd','020-444-4445','IT');
 
INSERT INTO vehicle (vehicleno, make, model, enginesize, mileage, mot, daily_rate, capacity, outletno) VALUES
    ('VH001','Audi'  ,'Q7'   ,'3.6L', 42000, DATE '2030-06-30', 85, 5, 'OU01'),  
    ('VH002','VW'    ,'Golf' ,'1.6L', 30000, DATE '2027-04-15', 45, 5, 'OU01'),  
    ('VH003','Ford'  ,'Focus','2.0L', 51000, DATE '2030-09-01', 40, 5, 'OU02'),  
    ('VH004','BMW'   ,'X5'   ,'3.6L', 25000, DATE '2030-03-20', 90, 5, 'OU02'),  
    ('VH005','Toyota','Yaris','1.5L', 18000, DATE '2026-11-11', 35, 5, 'OU03');  
 
INSERT INTO hire (hireno, startdate, enddate, mileagebefore, mileageafter, clientno, vehicleno) VALUES
    ('HR001', DATE '2024-03-01', DATE '2024-03-05',  5000,  5400, 'CL01','VH002'), 
    ('HR002', DATE '2025-01-10', DATE '2025-01-12', 30000, 30250, 'CL02','VH003'),
    ('HR003', DATE '2024-07-20', DATE '2024-07-25',  5000,  5300, 'CL05','VH001'), 
    ('HR004', DATE '2023-05-05', DATE '2023-05-09',  5000,  5200, 'CL01','VH005'), 
    ('HR005', DATE '2025-02-15', DATE '2025-02-20', 25000, 25500, 'CL03','VH004'); 
 
INSERT INTO faultreport (faultno, hireno, staffno, datecheck, milage) VALUES
    ('FR001','HR003','ST01', DATE '2024-07-26',  5350),  
    ('FR002','HR005','ST02', DATE '2025-02-21', 25600),  
    ('FR003','HR001','ST04', DATE '2024-03-06',  5450),  
    ('FR004','HR002','ST02', DATE '2025-01-13', 30300);  
 
INSERT INTO manager (staffno, outletno) VALUES
    ('ST01','OU01'),  
    ('ST02','OU02'),  
    ('ST03','OU03');