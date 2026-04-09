-- USERS
INSERT INTO users VALUES 
('u1','John','9999999999','john@mail.com','Address1'),
('u2','Alice','8888888888','alice@mail.com','Address2');

-- BOOKINGS
INSERT INTO bookings VALUES 
('b1','2021-11-10 10:00:00','101','u1'),
('b2','2021-10-15 12:00:00','102','u2');

-- ITEMS
INSERT INTO items VALUES 
('i1','Paratha',20),
('i2','Veg Curry',100);

-- BOOKING COMMERCIALS
INSERT INTO booking_commercials VALUES 
('c1','b1','bill1','2021-11-10','i1',5),
('c2','b1','bill1','2021-11-10','i2',2),
('c3','b2','bill2','2021-10-15','i2',15);