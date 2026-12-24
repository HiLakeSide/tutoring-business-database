CREATE TABLE Memberships (
    p_id INT PRIMARY KEY,
    tier_name VARCHAR(50),
    total_sessions_allowed INT,
    price INT
);

CREATE TABLE Parents (
    p_id INT PRIMARY KEY,
    pname VARCHAR(100),
    phone_num VARCHAR(15),
    address VARCHAR(255),
    FOREIGN KEY (p_id) REFERENCES Memberships(p_id)
);

CREATE TABLE Students (
    s_id INT PRIMARY KEY,
    p_id INT,
    name VARCHAR(100),
    birthdate DATE,
    grade_level VARCHAR(20),
    FOREIGN KEY (p_id) REFERENCES Parents(p_id)
);

CREATE TABLE Staff (
    Staff_id INT PRIMARY KEY,
    name VARCHAR(100),
    title VARCHAR(50),
    salary INT,
    ssn VARCHAR(11),
    birthdate DATE
);

CREATE TABLE Tutors (
    Staff_id INT PRIMARY KEY,
    name VARCHAR(100),
    grade_level_taught VARCHAR(100),
    Subjects VARCHAR(100),
    UNIQUE (Staff_id, Subjects),
    FOREIGN KEY (Staff_id) REFERENCES Staff(Staff_id)
);

CREATE TABLE Schedules (
    app_id INT PRIMARY KEY,
    s_id INT,
    Staff_id INT,
    Subject VARCHAR(50),
    appt_date DATE,
    time_slot VARCHAR(20),
    FOREIGN KEY (s_id) REFERENCES Students(s_id),
    FOREIGN KEY (Staff_id, Subject) REFERENCES Tutors(Staff_id, Subjects)
);

CREATE TABLE Attendance (
    att_id INT PRIMARY KEY,
    s_id INT,
    app_id INT,
    checkin_time DATETIME,
    checkout_time DATETIME,
    FOREIGN KEY (s_id) REFERENCES Students(s_id),
    FOREIGN KEY (app_id) REFERENCES Schedules(app_id)
);

CREATE TABLE Performance (
    perf_id INT PRIMARY KEY,
    s_id INT,
    app_id INT,
    review INT,
    FOREIGN KEY (s_id) REFERENCES Students(s_id),
    FOREIGN KEY (app_id) REFERENCES Schedules(app_id)
);
