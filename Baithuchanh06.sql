create database cine_magic;
use cine_magic;

insert into movie (title, duration, age_rating)
values 
('avengers: secret wars', 150, 13),
('fast & furious 11', 140, 16),
('the nun 2', 120, 18),
('kung fu panda 4', 100, 0);

insert into room (room_name, capacity, status)
values
('phong 1', 100, 'active'),
('phong 2', 80, 'maintenance'),
('phong 3', 120, 'active');

insert into showtime (movie_id, room_id, start_time)
values
(1, 1, '2026-05-01 09:00:00'),
(2, 1, '2026-05-01 13:00:00'),
(3, 3, '2026-05-01 15:00:00'),
(4, 3, '2026-05-01 18:00:00'),
(1, 3, '2026-05-01 21:00:00');

insert into ticket (showtime_id, customer_name, seat_number)
values
(1, 'nguyen van a', 'a1'),
(1, 'tran thi b', 'a2'),
(2, 'le van c', 'b1'),
(2, 'pham thi d', 'b2'),
(3, 'hoang van e', 'c1'),
(3, 'do thi f', 'c2'),
(4, 'vu van g', 'd1'),
(4, 'bui thi h', 'd2'),
(5, 'dang van i', 'e1'),
(5, 'ngo thi k', 'e2');

use cine_magic;

update screen_room
set status = 'maintenance'
where room_id = 1;

update showtime
set room_id = 2
where room_id = 1;

delete from ticket
where phone = '0987654321';

delete from ticket
where showtime_id in (
    select showtime_id from showtime where movie_id = 3
);

delete from showtime
where movie_id = 3;

delete from movie
where movie_id = 3;