create database airline;
use airline;

create table flight(
flight_id INT  auto_increment primary key,
flight_no VARCHAR(20),
airline VARCHAR(20),
origin VARCHAR(20),
destination VARCHAR(20),
departure_time datetime,
arrival_time datetime
);
alter table flight
modify departure_time time,
modify arrival_time time;

alter table passenger
modify phone_no varchar(15);

create table passenger(
passenger_id INT  auto_increment primary key,
passenger_name varchar(50),
phone_no varchar(15),
email varchar(50)
);

create table booking(
booking_id int auto_increment primary key,
flight_id int,
passenger_id INT,
booking_date datetime,
seat_number Varchar(20),
foreign key (flight_id) REFERENCES flight(flight_id),
foreign key (passenger_id) REFERENCES passenger(passenger_id)
);
drop table booking;
select * from flight;
drop table passenger;
Insert into flight(flight_no,airline, origin,destination,departure_time, arrival_time)
values
('AI101', 'Air India', 'Mumbai','Delhi','2025-08-19 08:30', '2025-08-19 10:45'),
('EK202','Emirates','Delhi','Dubai','2025-08-19 13:15','2025-08-19 15:30'),
('BA303','British Airways','London','New York','2025-08-20 09:00','2025-08-20 13:00'),
('QR404','Qatar Airways','Doha','Sydney','2025-08-21 21:00','2025-08-22 11:15');

INSERT INTO passenger (passenger_name, phone_no, email) 
VALUES
('Rahul Sharma', '9876543210', 'rahul@gmail.com'),
('Priya Mehta', '9123456780', 'priya@yahoo.com'),
('Amit Verma', '9988776655', 'amit@hotmail.com'),
('Sneha Rao', '9090909090', 'sneha@outlook.com');

Insert into booking( flight_id, passenger_id, booking_date, seat_number)
values
(4, 1, '2025-08-15', 'A36' ),
(3, 2, '2025-08-10', 'D01'),
(2, 4, '2025-07-13', 'A12'),
(1, 3, '2025-07-09', 'B67');

START TRANSACTION;

INSERT INTO booking (flight_id, passenger_id, booking_date, seat_number)
SELECT flight_id, 2, NOW(), 'C22'
FROM flight
WHERE flight_no = 'QR404';

-- Check if a row got inserted
SELECT ROW_COUNT() AS rows_added;

COMMIT;

Select
b.booking_id,
b.booking_date,
p.passenger_name,
p.phone_no,
p.email,
f.flight_no,
f.airline,
f.origin,
f.destination,
f.departure_time,
f.arrival_time
from booking b
join passenger p on b.passenger_id=p.passenger_id
join flight f on b.flight_id=f.flight_id;

Select * from booking b
Join passenger p on b.passenger_id=p.passenger_id
join flight f on b.flight_id=f.flight_id
where f.airline='Air India';
 
Select 
f.origin,
f.destination
from flight f
Join booking b on f.flight_id=b.flight_id
join passenger p on b.passenger_id=p.passenger_id
where p.passenger_name='Rahul sharma';
  
select * from flight
where origin='Mumbai';

select p.passenger_name, p.phone_no, p.email
from passenger p
join booking b on p.passenger_id=b.passenger_id
join flight f on b.booking_id=f.flight_id
where f.airline='Qatar Airways';

select b.booking_date, p.passenger_name
from booking b
join flight f on b.flight_id=f.flight_id
join passenger p on b.passenger_id=p.passenger_id
where f.destination='New York';

select count(booking_id) from booking
where booking_date > '2025-07-01 00:00:00';

select p.passenger_name, f.flight_no, f.airline 
from booking b
join flight f on b.flight_id=f.flight_id
join passenger p on b.passenger_id=p.passenger_id;
 
 select airline, count(flight_no) from flight
 where arrival_time < '2025-08-22 5:00'
 group by airline;
 
 select passenger_name from passenger 
 where upper(right(email,10))= '@gmail.com';
 
 select p.passenger_name, timestampdiff(hour,f.departure_time, f.arrival_time) as duration_hours
 from booking b
 join passenger p on b.passenger_id=p.passenger_id
 join flight f on b.flight_id=f.flight_id;
 
 select airline,count(p.passenger_name) as passengers
 from booking b
 join flight f on b.flight_id=f.flight_id
 join passenger p on b.passenger_id=p.passenger_id
 group by f.airline;
 
 select airline,flight_no,min(departure_time)
 from flight
 where date(departure_time)='2025-08-19'
 group by airline, flight_no;
 
 select p.passenger_name
 from booking b
 join passenger p on b.passenger_id=p.passenger_id
 join flight f on b.flight_id=f.flight_id
 where f.origin <> f.destination;

select p.passenger_name, f.flight_no, dayname(f.departure_time) as flight_day
 from booking b
 join passenger p on b.passenger_id=p.passenger_id
 join flight f on b.flight_id=f.flight_id;
 
 select p.passenger_name 
 from booking b
 join passenger p on b.passenger_id=p.passenger_id
 join flight f on b.flight_id=f.flight_id
 where datediff(f.departure_time, b.booking_date) between 5 and 20;
 
 
