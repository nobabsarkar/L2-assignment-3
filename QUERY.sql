CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    full_name Text,
    email Text UNIQUE,
    role Text,
    phone_number Text
)
INSERT INTO Users (user_id, full_name, email, role, phone_number) VALUES
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan', '+8801711111111'),
(2, 'Asif Haque', 'asif@mail.com', 'Football Fan', '+8801722222222'),
(3, 'Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager', '+8801733333333'),
(4, 'Jannat Ara', 'jannat@mail.com', 'Football Fan', NULL);



CREATE TABLE Matches (
    match_id SERIAL PRIMARY KEY,
    fixture Text,
    tournament_category Text,
    base_ticket_price INT,
    match_status Text
)
INSERT INTO Matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES
(101, 'Real Madrid vs Barcelona', 'Champions League', 150.00, 'Available'),
(102, 'Man City vs Liverpool', 'Premier League', 120.00, 'Selling Fast'),
(103, 'Bayern Munich vs PSG', 'Champions League', 130.00, 'Available'),
(104, 'AC Milan vs Inter Milan', 'Serie A', 90.00, 'Sold Out'),
(105, 'Juventus vs Roma', 'Serie A', 80.00, 'Available');



CREATE TABLE Bookings (
    booking_id SERIAL PRIMARY KEY,
    user_id INT references Users(user_id),
    match_id INT references Matches(match_id),
    seat_number Text,
    payment_status Text,
    total_cost INT
)
INSERT INTO Bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES
(501, 1, 101, 'A-12', 'Confirmed', 150.00),
(502, 1, 102, 'B-04', 'Confirmed', 120.00),
(503, 2, 101, 'A-13', 'Confirmed', 150.00),
(504, 2, 101, NULL, NULL, 150.00),
(505, 3, 102, 'C-20', 'Pending', 120.00);



select match_id, fixture, base_ticket_price from Matches
where tournament_category = 'Champions League'
And match_status = 'Available'


select * from Users where full_name Ilike 'tanvir%' 
or full_name Ilike '%haque%'


select booking_id,user_id, match_id, coalesce(payment_status, 'Action Required') as systematic_status from bookings where payment_status is null


select booking_id, full_name, fixture, total_cost from bookings
inner join users on bookings.user_id = users.user_id
inner join matches on bookings.match_id =matches.match_id


select users.user_id, users.full_name, bookings.booking_id from users
left join bookings on users.user_id = bookings.user_id


select bookings.booking_id, bookings.match_id, bookings.total_cost from bookings
where total_cost > (
  select avg(total_cost) from bookings
)


select matches.match_id, matches.fixture, matches.base_ticket_price from matches
order by base_ticket_price desc limit 2 offset 1







