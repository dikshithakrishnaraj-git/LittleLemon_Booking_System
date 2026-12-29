
USE LittleLemonDB;

DELIMITER //

-- 1. Get maximum order quantity
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS MaxQuantity
    FROM Orders;
END //

-- 2. Add a booking after checking availability
CREATE PROCEDURE ManageBooking(
    IN p_BookingDate DATE,
    IN p_BookingSlot TIME,
    IN p_TableNumber INT,
    IN p_CustomerID INT,
    IN p_NumberOfGuests INT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Bookings
        WHERE BookingDate = p_BookingDate
        AND BookingSlot = p_BookingSlot
        AND TableNumber = p_TableNumber
        AND BookingStatus = 'Confirmed'
    ) THEN
        SELECT 'Table is already booked' AS Message;
    ELSE
        INSERT INTO Bookings
        (BookingDate, BookingSlot, TableNumber,
         CustomerID, NumberOfGuests, BookingStatus)
        VALUES
        (p_BookingDate, p_BookingSlot, p_TableNumber,
         p_CustomerID, p_NumberOfGuests, 'Confirmed');

        SELECT 'Booking successful' AS Message;
    END IF;
END //

-- 3. Update an existing booking
CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_BookingDate DATE,
    IN p_BookingSlot TIME
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Bookings
        WHERE BookingID = p_BookingID
    ) THEN
        UPDATE Bookings
        SET BookingDate = p_BookingDate,
            BookingSlot = p_BookingSlot
        WHERE BookingID = p_BookingID;

        SELECT 'Booking updated successfully' AS Message;
    ELSE
        SELECT 'Booking ID not found' AS Message;
    END IF;
END //

-- 4. Add a new booking
CREATE PROCEDURE AddBooking(
    IN p_BookingID INT,
    IN p_CustomerID INT,
    IN p_BookingDate DATE,
    IN p_BookingSlot TIME,
    IN p_TableNumber INT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Bookings
        WHERE BookingDate = p_BookingDate
        AND BookingSlot = p_BookingSlot
        AND TableNumber = p_TableNumber
        AND BookingStatus = 'Confirmed'
    ) THEN
        SELECT 'Table already booked' AS Message;
    ELSE
        INSERT INTO Bookings
        (BookingID, CustomerID, BookingDate,
         BookingSlot, TableNumber, NumberOfGuests)
        VALUES
        (p_BookingID, p_CustomerID, p_BookingDate,
         p_BookingSlot, p_TableNumber, 2);

        SELECT 'Booking added successfully' AS Message;
    END IF;
END //

-- 5. Cancel an existing booking
CREATE PROCEDURE CancelBooking(
    IN p_BookingID INT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Bookings
        WHERE BookingID = p_BookingID
    ) THEN
        UPDATE Bookings
        SET BookingStatus = 'Cancelled'
        WHERE BookingID = p_BookingID;

        SELECT 'Booking cancelled successfully' AS Message;
    ELSE
        SELECT 'Booking ID not found' AS Message;
    END IF;
END //

DELIMITER ;
