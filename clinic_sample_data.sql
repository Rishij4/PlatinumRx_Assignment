-- CLINICS
INSERT INTO clinics VALUES
('c1','City Clinic','Hyderabad','Telangana','India'),
('c2','Health Plus','Hyderabad','Telangana','India'),
('c3','Care Clinic','Bangalore','Karnataka','India');

-- CUSTOMERS
INSERT INTO customer VALUES
('u1','John','9999999999'),
('u2','Alice','8888888888'),
('u3','Bob','7777777777');

-- SALES
INSERT INTO clinic_sales VALUES
('o1','u1','c1',5000,'2021-09-10 10:00:00','Online'),
('o2','u2','c1',7000,'2021-09-15 11:00:00','Offline'),
('o3','u3','c2',3000,'2021-09-20 12:00:00','Online'),
('o4','u1','c3',8000,'2021-09-25 09:00:00','Offline'),
('o5','u2','c2',6000,'2021-10-10 10:00:00','Online');

-- EXPENSES
INSERT INTO expenses VALUES
('e1','c1','Equipment',2000,'2021-09-12'),
('e2','c1','Staff Salary',3000,'2021-09-18'),
('e3','c2','Maintenance',1000,'2021-09-22'),
('e4','c3','Rent',4000,'2021-09-28'),
('e5','c2','Supplies',1500,'2021-10-12');