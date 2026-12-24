INSERT INTO Memberships (p_id, tier_name, total_sessions_allowed, price) VALUES
(1, 'Gold', 24, 1200),
(2, 'Silver', 12, 650),
(3, 'Bronze', 8, 400),
(4, 'Gold', 24, 1200),
(5, 'Silver', 12, 650),
(6, 'Bronze', 8, 400),
(7, 'Gold', 24, 1200),
(8, 'Silver', 12, 650),
(9, 'Bronze', 8, 400),
(10, 'Gold', 24, 1200);

INSERT INTO Parents (p_id, pname, phone_num, address) VALUES
(1, 'John Doe', '555-0101', '123 Elm St'),
(2, 'Jane Smith', '555-0202', '456 Oak Ave'),
(3, 'Mike Johnson', '555-0303', '789 Pine Ln'),
(4, 'Emily Brown', '555-0404', '321 Maple Dr'),
(5, 'David Wilson', '555-0505', '654 Birch Rd'),
(6, 'Sarah Davis', '555-0606', '987 Cedar Ct'),
(7, 'Robert Miller', '555-0707', '147 Spruce Way'),
(8, 'Lisa Taylor', '555-0808', '258 Willow Pl'),
(9, 'James Anderson', '555-0909', '369 Ash Blvd'),
(10, 'Karen Thomas', '555-1010', '741 Chestnut St');

INSERT INTO Students (s_id, p_id, name, birthdate, grade_level) VALUES
(101, 1, 'Little Johnny Doe', '2015-04-12', '4th'),
(102, 2, 'Tommy Smith', '2014-01-05', '5th'),
(103, 3, 'Emma Johnson', '2012-09-18', '6th'),
(104, 4, 'Lucas Brown', '2016-11-22', '2nd'),
(105, 5, 'Olivia Wilson', '2011-03-30', '7th'),
(106, 6, 'Liam Davis', '2015-07-14', '4th'),
(107, 7, 'Sophia Miller', '2013-12-08', '5th'),
(108, 8, 'Noah Taylor', '2010-05-25', '8th'),
(109, 9, 'Ava Anderson', '2014-10-02', '5th'),
(110, 10, 'Ethan Thomas', '2012-02-17', '6th');

INSERT INTO Staff (Staff_id, name, title, salary, ssn, birthdate) VALUES
(201, 'Alice Johnson', 'Math Tutor', 45000, 'XXX-XX-0001', '1990-05-15'),
(202, 'Bob Williams', 'English Tutor', 42000, 'XXX-XX-0002', '1988-11-30'),
(203, 'Charlie Brown', 'Science Tutor', 46000, 'XXX-XX-0003', '1992-08-22'),
(204, 'Diana Prince', 'History Tutor', 41000, 'XXX-XX-0004', '1995-02-10'),
(205, 'Evan Wright', 'Math Tutor', 44000, 'XXX-XX-0005', '1991-04-05'),
(206, 'Fiona Gallagher', 'English Tutor', 43000, 'XXX-XX-0006', '1993-09-12'),
(207, 'George Clark', 'Science Tutor', 45000, 'XXX-XX-0007', '1987-12-01'),
(208, 'Hannah Abbott', 'History Tutor', 40000, 'XXX-XX-0008', '1994-06-18'),
(209, 'Ian Malcolm', 'Math Tutor', 48000, 'XXX-XX-0009', '1985-03-25'),
(210, 'Julia Child', 'English Tutor', 42000, 'XXX-XX-0010', '1989-08-15'),
(211, 'Kevin Malone', 'Receptionist', 35000, 'XXX-XX-0011', '1996-01-20'),
(212, 'Linda Belcher', 'Manager', 55000, 'XXX-XX-0012', '1980-10-10');

INSERT INTO Tutors (Staff_id, name, grade_level_taught, Subjects) VALUES
(201, 'Alice Johnson', '4th, 5th, 6th', 'Math'),
(202, 'Bob Williams', '4th, 5th, 6th', 'English'),
(203, 'Charlie Brown', '6th, 7th, 8th', 'Science'),
(204, 'Diana Prince', '5th, 6th, 7th', 'History'),
(205, 'Evan Wright', '7th, 8th, 9th', 'Math'),
(206, 'Fiona Gallagher', '6th, 7th, 8th', 'English'),
(207, 'George Clark', '8th, 9th, 10th', 'Science'),
(208, 'Hannah Abbott', '4th, 5th, 6th', 'History'),
(209, 'Ian Malcolm', '9th, 10th, 11th', 'Math'),
(210, 'Julia Child', '5th, 6th, 7th', 'English');

INSERT INTO Schedules (app_id, s_id, Staff_id, Subject, appt_date, time_slot) VALUES
(301, 101, 201, 'Math', '2024-03-04', 'Morning'),
(302, 101, 202, 'English', '2024-03-04', 'Afternoon'),
(303, 102, 205, 'Math', '2024-03-04', 'Morning'),
(304, 102, 206, 'English', '2024-03-04', 'Afternoon'),
(305, 103, 203, 'Science', '2024-03-05', 'Morning'),
(306, 103, 204, 'History', '2024-03-05', 'Afternoon'),
(307, 104, 201, 'Math', '2024-03-05', 'Morning'),
(308, 105, 205, 'Math', '2024-03-06', 'Morning'),
(309, 106, 206, 'English', '2024-03-06', 'Afternoon'),
(310, 107, 207, 'Science', '2024-03-07', 'Morning');

INSERT INTO Attendance (att_id, s_id, app_id, checkin_time, checkout_time) VALUES
(401, 101, 301, '2024-03-04 08:55:00', '2024-03-04 10:00:00'),
(402, 101, 302, '2024-03-04 13:00:00', '2024-03-04 14:00:00'),
(403, 102, 303, '2024-03-04 08:58:00', '2024-03-04 10:00:00'),
(404, 102, 304, '2024-03-04 13:05:00', '2024-03-04 14:00:00'),
(405, 103, 305, '2024-03-05 08:50:00', '2024-03-05 10:00:00'),
(406, 103, 306, '2024-03-05 13:02:00', '2024-03-05 14:00:00'),
(407, 104, 307, '2024-03-05 08:59:00', '2024-03-05 10:00:00'),
(408, 105, 308, '2024-03-06 08:55:00', '2024-03-06 10:00:00'),
(409, 106, 309, '2024-03-06 13:01:00', '2024-03-06 14:00:00'),
(410, 107, 310, '2024-03-07 08:57:00', '2024-03-07 10:00:00');

INSERT INTO Performance (perf_id, s_id, app_id, review) VALUES
(501, 101, 301, 4),
(502, 101, 302, 2),
(503, 102, 303, 5),
(504, 102, 304, 4),
(505, 103, 305, 3),
(506, 103, 306, 5),
(507, 104, 307, 2),
(508, 105, 308, 4),
(509, 106, 309, 3),
(510, 107, 310, 1);
