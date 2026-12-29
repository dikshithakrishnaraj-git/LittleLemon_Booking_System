
USE LittleLemonDB;

INSERT INTO Customers (FullName, Email, Phone) VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210'),
('Priya Sharma', 'priya@gmail.com', '9876543211'),
('Rahul Kumar', 'rahul@gmail.com', '9876543212');

INSERT INTO MenuItems (ItemName, Price) VALUES
('Pasta', 250.00),
('Pizza', 350.00),
('Burger', 180.00);

INSERT INTO Orders (CustomerID, MenuItemID, Quantity, OrderDate) VALUES
(1, 1, 2, '2026-12-20'),
(2, 2, 1, '2026-12-21'),
(3, 3, 3, '2026-12-22');

INSERT INTO Bookings
(BookingDate, BookingSlot, TableNumber, CustomerID, NumberOfGuests, BookingStatus)
VALUES
('2026-12-30', '18:00:00', 1, 1, 2, 'Confirmed'),
('2026-12-30', '19:00:00', 2, 2, 4, 'Confirmed'),
('2026-12-31', '18:30:00', 3, 3, 3, 'Confirmed');
