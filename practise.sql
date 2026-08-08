CREATE Database test_db;
USE test_db;

CREATE Table greetings (id INT PRIMARY KEY, message VARCHAR 255)

INSERT into greetings (id, message) VALUES (1, 'Hello Worlds');

SELECT message form greetings;