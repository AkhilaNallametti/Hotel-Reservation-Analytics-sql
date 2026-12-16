-- 1. Management wants to find guests who have made multiple bookings. What information would you need to identify them? 
-- Ans: Tables: bookings, guests
-- Columns: booking.guest_id, booking.booking_id, guest.guest_id, guests.guest_name, guests.guest_type
-- Realtion: The guest_id column connects the guests table with the bookings table so one to many relation (guest (1)- (many) bookings via guest_id)
-- Logical Flow: 1) Group the bookings table by guest_id. 
--               2) Count the bookings for each guest.
--               3) Keep only guests whose count is greater than 1. 
--               4) Join to guests to show the guest name and type

-- 2. The Operations team wants to identify stays that were checked in but later marked as no-show or cancelled. Where would you find the information needed to investigate this? 
-- Tables: stays
-- Columns: stays.stay_id, stays.booking_id, stays.check_in_date,stays.status
-- Realtion: The booking_id column connects the bookings and stays tables so  many to one realtion (stays(many)-(1) bookings via booking_id)
-- Logical Flow: 1) Look in stays, where the status is stored
--               2) Filter rows where check_in_date is NOT empty
--               3) Among them, Keep status = "no-show", or "cancelled"
--               4) Optionally join bookings to see channel, hotel, amount

-- 3. The Guest Experience team wants to compare Individual and Corporate guests based on their booking activity. Which tables and columns would you need? 
-- Tables: guests, bookings
-- Columns: guests.guest_type, guests.guest_id,bookings.booking_id, booking.total_amount, booking_night_booked
-- Relation: The guest_id columns connects to guests table with the bookings table so one to many realtion (guests(1)-(many) bookings via guest_id)
-- Logical Flow: 1) Join guests to bookings on guest_id.
--               2) Group by guest_type.
--               3) Comapre number of bookings, average amount, total amount and average nights between the groups

-- 4. The Operations team wants to compare different booking channels based on how many nights guests stay and how much they spend. Which tables would you need to connect? 
-- Tables: bookings (stays if actual nights are needed)
-- columns: bookings.booking_channel, booking.nights_stayed, bookings.total_amount, stays.nights_stayed
-- Realtion: The booking_id column connects the bookings table with the stays table so one to many realtion ( bookings(1) - (many) stays via booking_id)
-- Logical Flow: 1) Group bookings by booking_channel. 
--               2) Calculate average nights_booked and total/average total amount per channel
--               3) If actual stay length is wanted , join stays on booking_id and use nights_stayes instead. 
--               4) Compare channels

-- 5. The team wants to identify which staff members have handled stays and examine their recorded ratings. What information would you need? 
-- Tables: staff, stays
-- Columns: staff.staff_id, staff.staff_name, staff.rating, staff.department, staff.is_active, stays.stay_id
-- Realtion: The staff_id column connects the staff table with the stays table so one to many realtion (staff(1)-(many) stays via staff_id)
-- Logical Flow: 1) Join staff to stays on staff_id.
--               2) Group by staff member.
--               3) Count stays handled by each person.
--               4) Comapre the counts with each staff member's rating to see whether busier staff have different ratings.

-- 6: Operations wants to understand whether different room types are being booked for different stay durations. Which tables and columns would you need? 
-- Tables: rooms, stays
-- columns: rooms.room_type,stays.nights_stayed,stays.stay_duration_hrs,bookings.room_type_requested
-- Relation: The room_id column connects the rooms table with the stays table. The booking_id connects bookings with stays, while the requested room type is avialble in the bookings table (rooms(1)-(many) stays via room_id)
-- Logical Flow: 1) Join rooms to stays on room_id.
--               2) Group by room_type.
--               3) Calulate average nights_stayed / stay_duration-hrs.
--               4) Compare room types to see if some are used for longer stays
--               5) Optionally comapre room_type-requested(bookings) with the actual room_type assigned. 

-- 7. . Management wants to compare booking performance across different hotels. What information would you need from the database? 
-- Tables: hotels, bookings
-- columns: hotels.hotel_id, hotels.hotel_name, hotels.city, hotels.star_rating, bookings.booking_id,bookings.total_amount, booking.night_booked
-- Realtion: The hotel_id column connects the table hotels table with the bookings table so one to many realtion (hotels(1)-(many)bookings via hotel_id)
-- Logical Flow: 1) Join hotels to bookings on hotel_id. 
--               2) Group by hotel. 
--               3) Count bookings, sum total_amount, average nights. 
--               4) Compare hotels(also by city / star rating). 

-- 8. The Operations team wants to investigate whether larger room capacities are associated with higher service requests during a stay. Which information would you need, and where would you find it? 
-- Tables: rooms, stays
-- Columns: rooms.max_occupancy, rooms.room_id, stays.service_requests
-- Realtion: The room_id column connets the room table with the stays table so one to many realtion (rooms(1)-(many) stays via room_id)
-- Logical Flow: 1) Join rooms to stays on room_id. 
--               2) Group by max_occupancy. 
--               3) Calculate average (and total) service_requests. 
--               4) Check whether the average rises as capacity grows

-- 9. . Management wants to understand whether stay outcomes differ across booking channels. What tables and information would you bring together?  
-- Tables: stays, bookings
-- Columns: stays.status, stays.stay_id, bookings.booking_channel, booking.booking_id
-- Realtion: The booking_id column connects the bookings table with the stays table so one to many realtion (bookings(1)-(many) stays via bookig_id)
-- Logical Flow: 1) Join bookings to stays on booking_id. 
--               2) Group by booking_channel and status. 
--               3) Count stays in each combination.
--               4) Convert counts to percentage of each channels total, then compare checked-out, N0-Show, Cancelled and In-progress across channels. 

-- 10.  The Operations team wants to understand which guests have made bookings and how their stays are being handled. What information would you need to connect a guest with their bookings and stays?
-- Tables: guests, bookings, stays, staff
-- columns: guests.guest_id, guests.guest_name, bookings.booking_id, bookings.guest_id,stays.booking_id, stays.staff_id,22 staff.staff_id, staff.staff_name
-- Realtion: guests connects to bookings through guest_id
--           bookings connects to stays through booking_id
--           stays connects to staff through staff_id      (guests - booking(guest_id))
--                                                         (bookings - stays(booking_id))
--                                                         (stays - staff(staff_id))
-- Logical Flow: 1) Start from guests. 
--               2) Join bookings on guest_id. 
--               3) Join stays on booking_id. 
--               4) Join staff on staff_id. 
--               5) Result shows each guest, their bookings, the stays that followed, and the staff member who handled them. (Use LEFT JOIN if guest without bookings or bookings without stays should still appear)


CREATE DATABASE HOTEL_RESERVATION;
USE HOTEL_RESERVATION;
SHOW DATABASES;

-- GUESTS TABLES
CREATE TABLE GUESTS(
GUEST_ID VARCHAR(20) PRIMARY KEY,
GUEST_NAME VARCHAR(100) NOT NULL,
CITY VARCHAR(50),
GUEST_TYPE VARCHAR(50),
PREFERRED_ROOM_TYPE VARCHAR(20),
LOYALTY_TIER VARCHAR(20),
ACCOUNT_SINCE DATE
);
SHOW TABLES;
DESCRIBE GUESTS;

-- HOTELS TABLES
CREATE TABLE HOTELS(
HOTEL_ID VARCHAR(20) PRIMARY KEY,
HOTEL_NAME VARCHAR(100) NOT NULL,
CITY VARCHAR(50) NOT NULL,
STAR_RATING INT,
T0TAL_ROOMS INT,
OPENED_DATE DATE
);
SHOW TABLES;
DESCRIBE HOTELS;

-- STAFF TABLES
CREATE TABLE STAFF(
STAFF_ID VARCHAR(20) PRIMARY KEY,
STAFF_NAME VARCHAR(10) NOT NULL,
HIRE_DATE DATE,
RATING DECIMAL (3,2),
DEPARTMENT VARCHAR(30),
IS_ACTIVE VARCHAR(3) DEFAULT 'YES'
);
SHOW TABLES;
DESCRIBE STAFF;

--  ROOMS TABLES
CREATE TABLE ROOMS(
ROOM_ID VARCHAR(20) PRIMARY KEY,
HOTEL_ID VARCHAR(20) NOT NULL,
ROOM_TYPE VARCHAR(20) NOT NULL,
FLOOR_NUMBER INT,
MAX_OCCUPANCY INT,
PRICE_PER_NIGHT DECIMAL(10,2),
IS_ACTIVE VARCHAR(3) DEFAULT 'YES',
FOREIGN KEY (HOTEL_ID) REFERENCES HOTELS(HOTEL_ID)
);
SHOW TABLES;
DESCRIBE ROOMS;


-- BOOKINGS TABLE
CREATE TABLE BOOKINGS(
BOOKING_ID VARCHAR(20) PRIMARY KEY,
GUEST_ID VARCHAR(20) NOT NULL,
HOTEL_ID VARCHAR(20) NOT NULL,
BOOKING_DATE DATE,
ROOM_TYPE_REQUESTED VARCHAR(20),
BOOKING_CHANNEL VARCHAR(30),
NIGHTS_BOOKED INT,
TOTAL_AMOUNT DECIMAL(12,2),
FOREIGN KEY (GUEST_ID) REFERENCES GUESTS(GUEST_ID),
FOREIGN KEY (HOTEL_ID) REFERENCES HOTELS(HOTEL_ID)
);
SHOW TABLES;
DESCRIBE BOOKINGS;


-- STAYS TABLES
CREATE TABLE STAYS(
STAY_ID VARCHAR(20) PRIMARY KEY,
BOOKING_ID VARCHAR(20) NOT NULL,
ROOM_ID VARCHAR(20), 
STAFF_ID VARCHAR(20) ,
CHECK_IN_DATE DATE,
CHECK_OUT_DATE DATE,
STATUS VARCHAR(20),
NIGHTS_STAYED INT,
SERVICE_REQUEST INT DEFAULT 0,
STAY_DURATION_HRS INT,
FOREIGN KEY (BOOKING_ID) REFERENCES BOOKINGS(BOOKING_ID),
FOREIGN KEY (ROOM_ID) REFERENCES ROOMS (ROOM_ID),
FOREIGN KEY (STAFF_ID) REFERENCES STAFF(STAFF_ID)
);
SHOW TABLES;
DESCRIBE STAYS;

SET FOREIGN_KEY_CHECKS=0;
ALTER TABLE STAFF MODIFY STAFF_NAME VARCHAR(50);


-- Sprint 3: Basic Analysis / Data Exploration 

-- 1. What is the total number of guests? 
SELECT COUNT(*) AS TOTAL_GUESTS FROM GUESTS;
-- 2. What is the total number of bookings? 
SELECT COUNT(*) AS TOTAL_BOOKINGS FROM BOOKINGS;
-- 3. What is the total number of stays? 
SELECT COUNT(*) AS TOTAL_STAYS FROM STAYS;
-- 4. What are the different room types available? 
SELECT DISTINCT ROOM_TYPE FROM ROOMS;
-- 5. How many staff members are currently active? 
SELECT DISTINCT IS_ACTIVE FROM STAFF;
SELECT COUNT(*) AS ACTIVE_STAFF  FROM STAFF
WHERE IS_ACTIVE = "YES";
-- 6. What are the different booking channels? 
SELECT DISTINCT BOOKING_CHANNEL FROM BOOKINGS;
-- 7. What is the total booking amount across all bookings?
SELECT SUM(TOTAL_AMOUNT) AS TOTAL_BOOKING_AMOUNT FROM BOOKINGS;
-- 8. What is the average nights booked per booking? 
SELECT ROUND(AVG(NIGHTS_BOOKED),2) AS AVG_NIGHTS_BOOKED FROM BOOKINGS;


-- Sprint 4: Objective-Based Analysis 
-- 4.1 Understand Booking Demand
-- Business Objective: Understand where and how booking are being generated. 
USE HOTEL_RESERVATION;
-- Q1: WHICH HOTELS HAS THE HIGHEST NUMBER OF BOOKINGS
SELECT H.HOTEL_NAME, H.CITY,
COUNT(B.BOOKING_ID) AS TOTAL_BOOKINGS,
SUM(B.TOTAL_AMOUNT) AS TOTAL_BOOKING_AMOUNT FROM HOTELS H
JOIN BOOKINGS B ON H.HOTEL_ID = B.HOTEL_ID
GROUP BY H.HOTEL_NAME,H.CITY
ORDER BY TOTAL_BOOKINGS DESC;


-- Q2: WHICH BOOKING CHANNEL GENERATES THE MOST BOOKINGS?
SELECT BOOKING_CHANNEL,
COUNT(BOOKING_ID) AS TOTAL_BOOKINGS
FROM BOOKINGS
GROUP BY BOOKING_CHANNEL
ORDER BY TOTAL_BOOKINGS DESC;


-- 3: WHICH ROOM TYPE IS BOOKED MOST FREQUENTLY?
SELECT ROOM_TYPE_REQUESTED,
COUNT(BOOKING_ID) AS TOTAL_BOOKINGS
FROM BOOKINGS
GROUP BY ROOM_TYPE_REQUESTED
ORDER BY TOTAL_BOOKINGS DESC;

-- 4: HOW DOES BOOKING VOLUME CHANGE EACH MONTH?
SELECT 
YEAR(BOOKING_DATE) AS BOOKING_YEAR,
MONTH(BOOKING_DATE) AS BOOKING_MONTH,
COUNT(BOOKING_ID) AS TOTAL_BOOKING
FROM BOOKINGS
GROUP BY YEAR(BOOKING_DATE),MONTH(BOOKING_DATE)
ORDER BY BOOKING_YEAR,
BOOKING_MONTH;


-- 5:WHICH BOOKING CHANNEL GENERATES THE HIGHEST TOTAL BOOKING AMOUNT?
SELECT BOOKING_CHANNEL,
SUM(TOTAL_AMOUNT) AS TOTAL_BOOKING_AMOUNT
FROM BOOKINGS
GROUP BY BOOKING_CHANNEL
ORDER BY TOTAL_BOOKING_AMOUNT DESC;

-- 6: WHICH BOOKING CHANNEL HAS THE HIGHEST AVERAGE BOOKING AMOUNT?
SELECT 
BOOKING_CHANNEL,
AVG(TOTAL_AMOUNT) AS AVG_TOTAL_AMOUNT
FROM BOOKINGS
GROUP BY BOOKING_CHANNEL
ORDER BY AVG_TOTAL_AMOUNT DESC;


-- 4.2 Understand Guest Booking Behaviour 
-- Business Objective: The Guest Experience team wants to understand how guests are using the reservation service. 

 -- Q1: WHICH GUESTS HAVE MADE THE HIGHEST NUMBER OF BOOKINGS?
 SELECT G.GUEST_ID,
 G.GUEST_NAME,
 COUNT(BOOKING_ID) AS TOTAL_BOOKINGS
 FROM GUESTS G 
 JOIN BOOKINGS B ON G.GUEST_ID = B.GUEST_ID
 GROUP BY G.GUEST_ID, G.GUEST_NAME
 ORDER BY TOTAL_BOOKINGS DESC;
 
 -- Q2: WHICH GUESTS HAVE THE HIGHEST TOTAL BOOKING AMOUNT?
 SELECT G.GUEST_ID,
 G.GUEST_NAME,
 SUM(B.TOTAL_AMOUNT) AS TOTAL_BOOKING_AMOUNT
 FROM GUESTS G 
 JOIN BOOKINGS B ON G.GUEST_ID = B.GUEST_ID
 GROUP BY G.GUEST_ID , G.GUEST_NAME
 ORDER BY TOTAL_BOOKING_AMOUNT DESC;
 -- Q3: HOW DO GUEST BOOKINGS VARY ACROSS HOTELS?
 SELECT 
 G.GUEST_NAME,
 H.HOTEL_NAME,
 COUNT(B.BOOKING_ID) AS TOTAL_BOOKINGS
 FROM GUESTS G 
 JOIN BOOKINGS B ON G.GUEST_ID = B.GUEST_ID
 JOIN HOTELS H ON B.HOTEL_ID = H.HOTEL_ID
 GROUP BY G.GUEST_ID, G.GUEST_NAME,H.HOTEL_ID,H.HOTEL_NAME
 ORDER BY TOTAL_BOOKINGS DESC;
 
 -- Q4: HOW DOES BOOKING BEHAVIOUR DIFFER BETWEEN INDIVIDUAL AND CORPORATE GUESTS?
 SELECT G.GUEST_TYPE,
 COUNT(B.BOOKING_ID) AS TOTAL_BOOKINGS,
 SUM(B.TOTAL_AMOUNT) AS TOTAL_BOOKING_AMOUNT
 FROM GUESTS G 
 JOIN BOOKINGS  B ON G.GUEST_ID = B.GUEST_ID
 GROUP BY G.GUEST_TYPE
 ORDER BY TOTAL_BOOKING_AMOUNT DESC;
 
 -- Q5:HOW DOES GUEST BOOKING BEHAVIOR CHANGE OVER TIME
 SELECT G.GUEST_TYPE,
 YEAR(B.BOOKING_DATE) AS BOOKING_YEAR,
 MONTH(B.BOOKING_DATE) AS BOOKING_MONTH,
 COUNT(B.BOOKING_ID) AS TOTAL_BOOKINGS,
 SUM(B.TOTAL_AMOUNT) AS TOTAL_BOOKING_AMOUNT
 FROM GUESTS G 
 JOIN BOOKINGS B ON G.GUEST_ID = B.GUEST_ID
 GROUP BY G.GUEST_TYPE,
 YEAR(B.BOOKING_DATE), MONTH(B.BOOKING_DATE)
 ORDER BY BOOKING_YEAR,
 BOOKING_MONTH,
 G.GUEST_TYPE;
 
 -- 4.3 Evaluate Stay Performance
 -- Business Objective: The Operations team wants to understand how well stays are being completed. 
 -- 1.HOW MANY STAYS ARE HANDLE BY EACH HOTEL?
 SELECT H.HOTEL_NAME,
 COUNT(S.STAY_ID) AS TOTAL_STAYS
 FROM HOTELS H 
 JOIN BOOKINGS B 
 ON H.HOTEL_ID = B.HOTEL_ID
 JOIN STAYS S 
 ON B.BOOKING_ID = S.BOOKING_ID
 GROUP BY H.HOTEL_ID, H.HOTEL_NAME
 ORDER BY TOTAL_STAYS DESC;
 
 -- 2 WHAT IS THE AVERAGE STAY DURATION FOR EACH HOTEL?
 SELECT H.HOTEL_NAME,
 AVG(S.NIGHTS_STAYED) AS AVG_STAY_DURATION
 FROM HOTELS H 
 JOIN BOOKINGS B 
 ON H.HOTEL_ID = B.HOTEL_ID
 JOIN STAYS S 
 ON B.BOOKING_ID = S.BOOKING_ID
 GROUP BY H.HOTEL_NAME , H.HOTEL_ID
 ORDER BY AVG_STAY_DURATION DESC;
 
 -- 3.WHAT ARE THE DIFFERENT STAY STATUSES AND THEIR COUNTS?
 SELECT STATUS,
 COUNT(STAY_ID) AS TOTAL_STAYS
 FROM STAYS
 GROUP BY STATUS
 ORDER BY TOTAL_STAYS DESC;
 
 -- 4.WHICH HOTELS HAVE MORE CANCELLED AND NO-SHOW STAYS?
 SELECT H.HOTEL_NAME,S.STATUS,
 COUNT(S.STAY_ID) AS TOTAL_STAYS
 FROM HOTELS H 
 JOIN BOOKINGS B 
 ON H.HOTEL_ID = B.HOTEL_ID
 JOIN STAYS S 
 ON B.BOOKING_ID = S.BOOKING_ID
 WHERE S.STATUS IN("CANCELLED", "NO-SHOW")
 GROUP BY H.HOTEL_ID , H.HOTEL_NAME, S.STATUS
 ORDER BY TOTAL_STAYS DESC;
 
 -- 5. HOW DOES STAY PERFORMANCE CHANGE OVER TIME?
 SELECT 
 YEAR(S.CHECK_IN_DATE) AS STAY_YEAR,
 MONTH(S.CHECK_IN_DATE) AS STAY_MONTH,
 COUNT(S.STAY_ID) AS TOTAL_STAYS
 FROM STAYS S 
 GROUP BY
 YEAR(S.CHECK_IN_DATE),
 MONTH(S.CHECK_IN_DATE)
 ORDER BY STAY_YEAR,STAY_MONTH;
 
 -- 6. WHICH HOTEL HAS THE HIGHEST NUMBER OF STAYS?
  SELECT H.HOTEL_NAME, H.CITY,
  COUNT(S.STAY_ID) AS TOTAL_STAYS
  FROM STAYS S
  JOIN BOOKINGS B ON S.BOOKING_ID = B.BOOKING_ID
  JOIN HOTELS H ON B.HOTEL_ID = H.HOTEL_ID
  GROUP BY H.HOTEL_NAME, H.CITY
  ORDER BY TOTAL_STAYS DESC;
 
 
 -- 4.4 Understand Staff and Room Performance
 -- Business Objective: The Operations team wants to understand how its hotel resources are being utilized and how they are performing. 
 -- 1. HOW MANY STAYS ARE HANDLED BY EACH STAFF MEMBER?
 SELECT ST.STAFF_ID,
 ST.STAFF_NAME,
 COUNT(S.STAY_ID) AS TOTAL_STAYS 
 FROM STAFF ST 
 JOIN STAYS S 
 ON ST.STAFF_ID = S.STAFF_ID
 GROUP BY ST.STAFF_ID, ST.STAFF_NAME
 ORDER BY TOTAL_STAYS DESC;
 
 -- 2.WHAT ARE THE STAY OUTCOMES HANDLED BY EACH STAFF MEMBER?
 SELECT ST.STAFF_NAME,
 S.STATUS,
 COUNT(S.STAY_ID) AS TOTAL_STAYS
 FROM STAFF ST 
 JOIN STAYS S 
 ON ST.STAFF_ID = S.STAFF_ID
 GROUP BY ST.STAFF_ID, ST.STAFF_NAME, S.STATUS
 ORDER BY ST.STAFF_NAME;
 
 -- 3.WHAT IS THE AVERAGE STAY DURATION HANDLED BY EACH STAFF MEMBER?
 SELECT ST.STAFF_NAME,
 AVG(S.STAY_DURATION_HRS) AS AVG_STAY_DURATION
 FROM STAFF ST 
 JOIN STAYS S ON ST.STAFF_ID = S.STAFF_ID
 GROUP BY ST.STAFF_ID, ST.STAFF_NAME
 ORDER BY AVG_STAY_DURATION DESC;
 
 -- 4. HOW MANY ROOMS ARE AVAILABLE UNDER EACH ROOM TYPE
 SELECT ROOM_TYPE,
 COUNT(ROOM_ID) AS TOTAL_ROOMS
 FROM ROOMS
 GROUP BY ROOM_TYPE
 ORDER BY TOTAL_ROOMS DESC;
 
 -- 5.HOW MANY STAYS ARE RECORDED FOR EACH ROOM TYPE?
 SELECT R.ROOM_TYPE,
 COUNT(S.STAY_ID) AS TOTAL_STAYS
 FROM ROOMS R 
 JOIN STAYS S ON R.ROOM_ID = S.ROOM_ID
 GROUP BY R.ROOM_TYPE
 ORDER BY TOTAL_STAYS;
 -- 6. WHICH STAFF MEMBER HANDLED THE HIHGEST NUMBER OF STAYS?
 SELECT ST.STAFF_ID, ST.STAFF_NAME,ST.DEPARTMENT,
 COUNT(S.STAY_ID) AS TOTAL_STAYS
 FROM STAFF ST 
 JOIN STAYS S ON ST.STAFF_ID = S.STAFF_ID
 GROUP BY ST.STAFF_ID , ST.STAFF_NAME, ST.DEPARTMENT
 ORDER BY TOTAL_STAYS DESC;
 
 
 -- 4.5 Identify Booking and Stay Problems 
 -- Business Objective: The Operations team wants to understand why some bookings require additional effort or fail to result in a completed stay. 
 -- 1.WHICH HOTELS HAS THE HIGHEST NUMBER OF CANCELLED AND NO-SHOW STAYS?
SELECT H.HOTEL_NAME, H.CITY,
SUM(S.STATUS = "CANCELLED") AS CANCELLED_STAYS,
SUM(S.STATUS = 'NO-SHOW')   AS NO_SHOW_STAYS,
COUNT(*)                    AS PROBLEM_STAYS
FROM STAYS S
JOIN BOOKINGS B ON S.BOOKING_ID = B.BOOKING_ID
JOIN HOTELS H   ON B.HOTEL_ID = H.HOTEL_ID
WHERE S.STATUS IN ('CANCELLED', 'NO-SHOW')
GROUP BY H.HOTEL_NAME, H.CITY
ORDER BY PROBLEM_STAYS DESC;
 
 
 -- 3. WHAT IS THE DISTRIBUTION OF DIFFERENT STAY STATUS?
 SELECT STATUS,
 COUNT(STAY_ID) AS TOTAL_STAYS
 FROM STAYS
 GROUP BY STATUS
 ORDER BY TOTAL_STAYS DESC;
 
 -- 4.WHICH HOTELS RECEIVE THE HIGHEST NUMBER OF SERVICE REQUESTS?
 SELECT H.HOTEL_NAME,
 SUM(S.SERVICE_REQUEST) AS TOTAL_SERVICE_REQUEST
 FROM HOTELS H 
 JOIN BOOKINGS B 
 ON H.HOTEL_ID = B.HOTEL_ID
 JOIN STAYS S 
 ON B.BOOKING_ID = S.BOOKING_ID
 GROUP BY H.HOTEL_ID,H.HOTEL_NAME
 ORDER BY TOTAL_SERVICE_REQUEST DESC;
 
 
-- 4.6 Advanced Analysis (Problem rate % and Ranking)
USE HOTEL_RESERVATION;
-- 1. Problem rate % by hotel
SELECT H.HOTEL_NAME,
COUNT(*) AS TOTAL_STAYS,
SUM(S.STATUS IN ('CANCELLED','NO-SHOW')) AS PROBLEM_STAYS,
ROUND(100 * SUM(S.STATUS IN ('CANCELLED','NO-SHOW')) / COUNT(*), 2) AS PROBLEM_RATE_PCT
FROM STAYS S
JOIN BOOKINGS B ON S.BOOKING_ID = B.BOOKING_ID
JOIN HOTELS H ON B.HOTEL_ID = H.HOTEL_ID
GROUP BY H.HOTEL_NAME
ORDER BY PROBLEM_RATE_PCT DESC;

-- 2. Problem rate % by booking channel
SELECT B.BOOKING_CHANNEL,
COUNT(*) AS TOTAL_STAYS,
SUM(S.STATUS IN ('CANCELLED','NO-SHOW')) AS PROBLEM_STAYS,
ROUND(100 * SUM(S.STATUS IN ('CANCELLED','NO-SHOW')) / COUNT(*), 2) AS PROBLEM_RATE_PCT
FROM STAYS S
JOIN BOOKINGS B ON S.BOOKING_ID = B.BOOKING_ID
GROUP BY B.BOOKING_CHANNEL
ORDER BY PROBLEM_RATE_PCT DESC;

-- 3. CTE + RANK: hotels ranked by revenue
WITH HOTEL_REVENUE AS (
  SELECT H.HOTEL_NAME, SUM(B.TOTAL_AMOUNT) AS REVENUE
  FROM HOTELS H
  JOIN BOOKINGS B ON H.HOTEL_ID = B.HOTEL_ID
  GROUP BY H.HOTEL_NAME
)
SELECT HOTEL_NAME, REVENUE,
RANK() OVER (ORDER BY REVENUE DESC) AS REVENUE_RANK
FROM HOTEL_REVENUE;
 
 
-- Final conclusions
-- Example:
-- "Through this Hotel Reservation Analytics project, I analysed booking demand, guest booking behaviour, stay performance, staff and 
-- room utilization, and booking-related problems using MySQL."
-- 4. Recommendations
-- Example:
-- Improve booking channels with lower booking activity.
-- Monitor hotels with more cancellations and no-shows.
-- Understand demand for popular room types.
-- Review service requests to improve guest experience.


-- ============================================================
-- FINAL OUTCOME
-- ============================================================
-- Business problem: StayPoint's Operations and Guest Experience
-- teams needed to understand booking demand, guest behaviour,
-- stay outcomes, and staff/room utilization.

-- Approach: Studied the ER diagram, built the hotel_reservation
-- database, imported six CSV tables (cleaning DD-MM-YYYY dates
-- through staging tables), and analysed the data with SQL.

-- Key findings:
-- 1. Demand: (top hotels / channels / room types, peak months)
-- 2. Guests: (repeat guests, Individual vs Corporate)
-- 3. Stays: (completion rate, no-show and cancellation rates)
-- 4. Resources: (staff workload, room-type usage)
-- 5. Problems: (channels/hotels with the highest problem rate)

-- Recommendations:
-- (e.g. focus marketing on the best-performing channel)
-- (e.g. reminders or deposits to reduce no-shows)
-- (e.g. rebalance staff workload)
-- ===========================================================
-- ===========================================================

 



















 




