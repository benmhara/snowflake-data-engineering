--> CREATE VIEW command to create a “truck_franchise” view of the following query
CREATE VIEW truck_franchise 
    AS
SELECT
    t.*,
    f.first_name AS franchisee_first_name,
    f.last_name AS franchisee_last_name
FROM tasty_bytes.raw_pos.truck t
JOIN tasty_bytes.raw_pos.franchise f
    ON t.franchise_id = f.franchise_id;

--> What is the “make” of the food truck for the franchisee with the first name of “Sara” and the last name of “Nicholson”?
DESCRIBE VIEW truck_franchise;
SELECT make FROM truck_franchise WHERE franchisee_first_name = 'Sara' AND franchisee_last_name = 'Nicholson';

--> Use the DESCRIBE VIEW command to see information about the test_database.test_schema.truck_franchise view. What value is in the “type” column for TRUCK_ID?
DESCRIBE VIEW TASTY_BYTES.RAW_POS.truck_franchise;

--> Drop the truck_franchise view using the DROP VIEW command. What is the status message in Results?
DROP VIEW truck_franchise;

--> Use the CREATE MATERIALIZED VIEW command to create a “truck_franchise_materialized” view, and base it on the same SQL query, reproduced here:
--> What description do you get in the result when you run the CREATE MATERIALIZED VIEW command?
CREATE MATERIALIZED VIEW truck_franchise_materialized 
    AS
SELECT
    t.*,
    f.first_name AS franchisee_first_name,
    f.last_name AS franchisee_last_name
FROM tasty_bytes.raw_pos.truck t
JOIN tasty_bytes.raw_pos.franchise f
    ON t.franchise_id = f.franchise_id;

--> Use the CREATE MATERIALIZED VIEW command to create a “nissan” view in the test_database database and the test_schema schema, based on this SQL query:
CREATE MATERIALIZED VIEW nissan 
    AS
SELECT
    t.*
FROM tasty_bytes.raw_pos.truck t
WHERE make = 'Nissan';
-- How many rows are in this “nissan” view?
SELECT COUNT(*) FROM nissan;

--> Drop the “nissan” materialized view using the DROP MATERIALIZED VIEW command. What is the status in the Results?
DROP MATERIALIZED VIEW nissan;