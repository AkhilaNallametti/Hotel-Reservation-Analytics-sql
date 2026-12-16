# Hotel Reservation Analytics (SQL)

## Description
SQL analysis of hotel reservation data for StayPoint hotels. The project covers booking demand, guest behavior, stay outcomes, and staff and room performance. Dataset provided by [Institute name] for training purposes (not shared in this repo).

## Business Objectives
- Understand booking demand by hotel, channel and room type
- Compare Individual vs Corporate guest behavior
- Evaluate stay performance and cancellations/no-shows
- Analyze staff workload and room usage

## Tools Used
- MySQL, MySQL Workbench

## Database Schema
6 tables: GUESTS, HOTELS, STAFF, ROOMS, BOOKINGS, STAYS

## SQL Concepts Used
JOINs, GROUP BY, aggregate functions, date functions, CTE, window function (RANK)

## Key Insights
- Cancellation and no-show rate is high across all hotels (about 33% to 39%). StayPoint Kochi Palace has the highest rate (39.20%), followed by Indore Plaza (38.41%) and Ahmedabad Plaza (38.33%).
- Problem rate is similar across booking channels (31% to 34%). Mobile App has the most stays (1,020) and the highest problem rate (33.82%).
- StayPoint Mumbai Grand (3,773,668.50) and StayPoint Mumbai Residency (3,759,079.52) are the top two hotels by booking revenue.

## Recommendations
- Send reminders and confirmations to reduce cancellations and no-shows, especially for Mobile App bookings.
- Review hotels with the highest problem rates, such as Kochi Palace and Indore Plaza.
- Study what drives revenue at the Mumbai hotels and apply it to other hotels.

## Screenshots

### Problem rate by hotel
![Problem rate by hotel](01_problem_rate_by_hotel.png)

### Problem rate by booking channel
![Problem rate by channel](02_problem_rate_by_channel.png)

### Hotels ranked by revenue (CTE + RANK)
![Hotel revenue rank](03_hotel_revenue_rank.png)

## Files
- Hotel_Reservation_Analytics-sql.sql: full SQL script (schema, exploration, analysis)

## Author
Akhila Nallametti
