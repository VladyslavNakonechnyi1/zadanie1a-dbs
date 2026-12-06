-- BRONZE vrstva: surové dáta zo CSV (všetko ako TEXT, čistenie a pretypovanie robí dbt v silver vrstve)
-- Spustenie cez psql z priečinka ingestion/data:  psql -U postgres -d amazonbooks -f ../1_bronze.sql
-- (alternatíva bez psql: python ingestion/load_bronze.py)
\set ON_ERROR_STOP on

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.occupations      (occupationid TEXT, name TEXT);
CREATE TABLE IF NOT EXISTS bronze.education_levels (educationid  TEXT, name TEXT);
CREATE TABLE IF NOT EXISTS bronze.users            (userid TEXT, fname TEXT, lname TEXT, age TEXT, gender TEXT, occupationid TEXT, educationid TEXT);
CREATE TABLE IF NOT EXISTS bronze.books            (isbn TEXT, title TEXT, author TEXT, year TEXT, publisher TEXT);
CREATE TABLE IF NOT EXISTS bronze.ratings          (isbn TEXT, userid TEXT, rating TEXT, datetime TEXT);

TRUNCATE bronze.occupations, bronze.education_levels, bronze.users, bronze.books, bronze.ratings;

\COPY bronze.occupations      FROM 'occupations.csv'      WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.education_levels FROM 'education_levels.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.users            FROM 'users.csv'            WITH (FORMAT CSV, HEADER TRUE)
-- books.csv nie je v UTF-8 (je v LATIN1), preto explicitné kódovanie
\COPY bronze.books            FROM 'books.csv'            WITH (FORMAT CSV, HEADER TRUE, ENCODING 'LATIN1')
\COPY bronze.ratings          FROM 'ratings.csv'          WITH (FORMAT CSV, HEADER TRUE)
