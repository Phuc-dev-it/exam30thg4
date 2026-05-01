create database cinema_db;
use cinema_db;

create table movies (
    id int primary key auto_increment,
    title varchar(255) not null,
    duration_minutes int,
    age_restriction int default 0,
    check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
    id int primary key auto_increment,
    name varchar(100) not null,
    max_seats int,
    status varchar(20) default 'active',
    check (status in ('active', 'maintenance'))
);

create table showtimes (
    id int primary key auto_increment,
    movie_id int,
    room_id int,
    show_time datetime,
    ticket_price decimal(10,2),
    check (ticket_price >= 0),
    foreign key (movie_id) references movies(id),
    foreign key (room_id) references rooms(id)
);

create table bookings (
    id int primary key auto_increment,
    showtime_id int,
    customer_name varchar(255),
    phone varchar(20),
    booking_date datetime,
    foreign key (showtime_id) references showtimes(id)
);