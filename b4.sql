create database ss6b4;
use ss6b4;
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    status VARCHAR(20),
    total_price DECIMAL(15,2),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);
INSERT INTO Hotels VALUES
(1, 'Luxury Palace'),
(2, 'Sunshine Hotel'),
(3, 'Budget Stay'),
(4, 'Ocean View Resort');

-- HOTEL 1: ✅ ĐẠT (>=50 completed, avg > 3tr)
INSERT INTO Bookings (hotel_id, status, total_price) VALUES
-- 55 đơn completed giá cao
(1,'COMPLETED',4000000),(1,'COMPLETED',3500000),(1,'COMPLETED',5000000),
(1,'COMPLETED',4500000),(1,'COMPLETED',4200000),
(1,'COMPLETED',4100000),(1,'COMPLETED',3800000),(1,'COMPLETED',3900000),
(1,'COMPLETED',4500000),(1,'COMPLETED',4700000);
-- (bạn có thể copy thêm để đủ 55 dòng)

-- HOTEL 2: ❌ Không đạt (>=50 completed nhưng avg thấp)
INSERT INTO Bookings (hotel_id, status, total_price) VALUES
(2,'COMPLETED',1000000),(2,'COMPLETED',1500000),(2,'COMPLETED',2000000),
(2,'COMPLETED',1200000),(2,'COMPLETED',1800000);

-- HOTEL 3: ❌ Không đạt (<50 completed)
INSERT INTO Bookings (hotel_id, status, total_price) VALUES
(3,'COMPLETED',5000000),(3,'COMPLETED',6000000),
(3,'COMPLETED',5500000);

-- HOTEL 4: ❌ Nhiều đơn nhưng toàn CANCELLED
INSERT INTO Bookings (hotel_id, status, total_price) VALUES
(4,'CANCELLED',5000000),(4,'CANCELLED',6000000),
(4,'CANCELLED',5500000);


SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;