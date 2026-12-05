CREATE SCHEMA IF NOT EXISTS amazonbooks;
USE amazonbooks;

CREATE TABLE dim_user (
  user_key VARCHAR(64) NOT NULL,
  user_id INT NOT NULL,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  age INT,
  age_group VARCHAR(10),
  gender VARCHAR(10),
  occupation VARCHAR(100),
  education_level VARCHAR(100),
  valid_from DATETIME,
  valid_to DATETIME,
  is_current BOOLEAN,
  PRIMARY KEY (user_key)
);

CREATE TABLE dim_book (
  isbn VARCHAR(20) NOT NULL,
  title VARCHAR(500),
  author VARCHAR(255),
  publication_year INT,
  publisher VARCHAR(255),
  PRIMARY KEY (isbn)
);

CREATE TABLE dim_date (
  date_id INT NOT NULL,
  rated_date DATE,
  day INT,
  month INT,
  year INT,
  day_of_week INT,
  day_name VARCHAR(20),
  week INT,
  month_name VARCHAR(20),
  quarter INT,
  PRIMARY KEY (date_id)
);

CREATE TABLE dim_time (
  time_id INT NOT NULL,
  rated_time TIME,
  second INT,
  minute INT,
  hour INT,
  time_of_day VARCHAR(20),
  PRIMARY KEY (time_id)
);

CREATE TABLE fact_rating (
  rating_id INT NOT NULL,
  user_key VARCHAR(64) NOT NULL,
  isbn VARCHAR(20) NOT NULL,
  date_id INT NOT NULL,
  time_id INT NOT NULL,
  rating SMALLINT,
  PRIMARY KEY (rating_id),
  FOREIGN KEY (user_key) REFERENCES dim_user (user_key),
  FOREIGN KEY (isbn) REFERENCES dim_book (isbn),
  FOREIGN KEY (date_id) REFERENCES dim_date (date_id),
  FOREIGN KEY (time_id) REFERENCES dim_time (time_id)
);
