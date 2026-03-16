CREATE DATABSECREATE DATABASE railway_management;
USE railway_management;

SHOW TABLES;
select * from TRAIN;
select * from STATION;
select * from SCHEDULE;
select * from TICKET; 
select * from PAYMENT;
select * from EMPLOYEE;


-- 1)List all passengers above 30 years.
SELECT passenger_name, age
FROM Passenger WHERE age > 30;

-- 2)Show all sleeper class ticket.
select * from Ticket
where class='sleeper';

-- 3)Shows the employees working at station_id 4.
SELECT employee_name, role FROM Employee 
WHERE station_id=4;

-- 4)Find total payments which are pending.
SELECT COUNT(*) AS total_pending FROM Payment 
WHERE payment_status='pending';

-- 5)List top 3 expensive tickets.
SELECT * FROM Ticket
ORDER BY fare DESC
LIMIT 3;

-- 6)Show the total revenue of cash payment.
SELECT payment_mode, SUM(amount) AS total_amount
FROM Payment
GROUP BY payment_mode
having payment_mode= 'cash';

-- 7)Display top 5 trains with highest average.
SELECT train_id, AVG(fare) AS avg_fare
FROM Ticket
GROUP BY train_id
ORDER BY avg_fare DESC
LIMIT 5;

-- 8) Find stations with more than 1 employee.
SELECT station_id, COUNT(employee_id) AS emp_count
FROM Employee
GROUP BY station_id
HAVING COUNT(employee_id) >1;

-- 9)Show the train where Passenger trains stop.
SELECT DISTINCT s.station_name FROM Station s
JOIN Schedule sc 
ON s.station_id=sc.station_id
JOIN Train t ON sc.train_id=t.train_id
WHERE t.train_type='passenger';

-- 10)Find Passengers who booked AC tickets.
SELECT DISTINCT p.passenger_name FROM Passenger p
JOIN Ticket t 
ON p.passenger_id=t.passenger_id
WHERE t.class='AC';

-- 11)Find the train schedule with stations names.
SELECT t.train_name, s.station_name, sc.arrival_time, sc.departure_time
FROM Schedule sc
JOIN Train t 
ON sc.train_id=t.train_id
JOIN Station s 
ON sc.station_id=s.station_id;

-- 12)Show the most frequently use payment mode.
SELECT payment_mode, COUNT(*) AS usage_count
FROM Payment
GROUP BY payment_mode
ORDER BY usage_count desc
LIMIT 1;

-- 13)List employees working at stations located in West Bengal.
SELECT employee_name
FROM Employee
WHERE station_id IN (
                     SELECT station_id
					 FROM Station
					 WHERE state = 'West Bengal');
                     
 -- 14)Find trains whose average ticket fare is above ₹1500.
SELECT train_name
FROM Train
WHERE train_id IN (
                  SELECT train_id
				  FROM Ticket
				  GROUP BY train_id
                  HAVING AVG(fare) > 1500);

-- 15)Display all schedules for train_id 105.
SELECT * FROM Schedule
 WHERE train_id=105;
 
 -- 16)Count ticket by class.
 SELECT class, COUNT(*) AS total_tickets
FROM Ticket
GROUP BY class;

-- 17) Count Passengers by Gender.
SELECT gender, COUNT(*) AS total_passengers
FROM Passenger
GROUP BY gender;


