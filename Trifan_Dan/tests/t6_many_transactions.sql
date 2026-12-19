-- Test 6: 20 small transactions, half a second apart, while the sink restarts.
-- Each one replaces the current budget row of RIV (club 2).
USE football_bt;
SET time_zone = '+00:00';
SET @valid_open = '9999-12-31';
SET @tx_open = '9999-12-31 23:59:59.999999';

START TRANSACTION;
SET @sim_now = '2026-07-01 10:01:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 1 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9010000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:02:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 2 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9020000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:03:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 3 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9030000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:04:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 4 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9040000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:05:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 5 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9050000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:06:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 6 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9060000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:07:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 7 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9070000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:08:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 8 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9080000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:09:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 9 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9090000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:10:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 10 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9100000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:11:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 11 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9110000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:12:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 12 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9120000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:13:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 13 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9130000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:14:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 14 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9140000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:15:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 15 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9150000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:16:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 16 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9160000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:17:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 17 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9170000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:18:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 18 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9180000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:19:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 19 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9190000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);

START TRANSACTION;
SET @sim_now = '2026-07-01 10:20:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T6: RIV budget change 20 of 20');
SET @tx_id = LAST_INSERT_ID();
UPDATE club_version
SET tx_to = @sim_now
WHERE club_id = 2 AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO club_version (club_id, name, budget_eur, valid_from, tx_from, tx_id)
VALUES (2, 'Riverside United', 9200000.00, '2026-01-01', @sim_now, @tx_id);
COMMIT;
DO SLEEP(0.5);
