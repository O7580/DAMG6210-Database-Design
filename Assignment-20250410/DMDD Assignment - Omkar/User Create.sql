-- Create a new user MYUSER with the specified password.
CREATE USER MYUSER IDENTIFIED BY Password#123;
 
-- Set the default tablespace for MYUSER to 'users' and allow unlimited quota.
ALTER USER MYUSER DEFAULT TABLESPACE users QUOTA UNLIMITED ON users;
 
-- Assign the temporary tablespace 'TEMP' to MYUSER for sorting operations.
ALTER USER MYUSER TEMPORARY TABLESPACE TEMP;
 
-- Grant MYUSER the ability to connect to the database.
GRANT CONNECT TO MYUSER;
 
-- Grant MYUSER permissions to create a session, tables, views, sequences, and alter session settings.
GRANT CREATE SESSION, CREATE VIEW, CREATE TABLE, ALTER SESSION, CREATE SEQUENCE TO MYUSER;
 
-- Grant MYUSER additional privileges to create synonyms, database links, and manage resources.
-- Also provides unlimited tablespace usage.
GRANT CREATE SYNONYM, CREATE DATABASE LINK, RESOURCE, UNLIMITED TABLESPACE TO MYUSER;