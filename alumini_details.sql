
CREATE DATABASE alumni_db;
USE alumni_db;
CREATE TABLE alumni (
    alumni_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    graduation_year INT,
    department VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    company VARCHAR(100)
);

CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,
    location VARCHAR(100)
);

CREATE TABLE registrations (
    reg_id INT AUTO_INCREMENT PRIMARY KEY,
    alumni_id INT,
    event_id INT,
    status VARCHAR(50),
    FOREIGN KEY (alumni_id) REFERENCES alumni(alumni_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id)
);

INSERT INTO alumni (name,graduation_year,department,email,phone,company) VALUES
('Akash',2023,'IT','akash@gmail.com','9876543210','TCS'),
('Rahul',2022,'CSE','rahul@gmail.com','9876500000','Infosys'),
('Priya',2021,'ECE','priya@gmail.com','9876511111','Wipro');

INSERT INTO events (event_name,event_date,location) VALUES
('Alumni Meet 2024','2024-07-01','Chennai'),
('Tech Talk','2024-08-10','Online');

INSERT INTO registrations (alumni_id,event_id,status) VALUES
(1,1,'Registered'),
(2,1,'Registered'),
(3,2,'Registered');
SELECT
a.name,
a.department,
e.event_name,
e.event_date,
r.status
FROM registrations r
JOIN alumni a ON r.alumni_id = a.alumni_id
JOIN events e ON r.event_id = e.event_id;

CREATE VIEW alumni_event_report AS
SELECT
a.name,
a.company,
e.event_name,
e.event_date
FROM registrations r
JOIN alumni a ON r.alumni_id = a.alumni_id
JOIN events e ON r.event_id = e.event_id;

SELECT * FROM alumni_event_report;

DELIMITER $$

CREATE PROCEDURE register_event(
IN aid INT,
IN eid INT
)
BEGIN
    INSERT INTO registrations(alumni_id,event_id,status)
    VALUES(aid,eid,'Registered');
END $$

DELIMITER ;
SELECT graduation_year, COUNT(*) AS total_alumni
FROM alumni
GROUP BY graduation_year;
