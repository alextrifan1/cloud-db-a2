-- Test 2: new column on coach, then a row that uses it.
USE football_bt;
ALTER TABLE coach ADD note VARCHAR(100);
INSERT INTO coach (first_name, last_name, note)
VALUES ('Nina', 'Foster', 'added after the schema change');
