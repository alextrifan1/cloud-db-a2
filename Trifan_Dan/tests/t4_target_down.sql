-- Test 4: three transactions written while PostgreSQL is stopped.
USE football_bt;
SET time_zone = '+00:00';
SET @valid_open = '9999-12-31';
SET @tx_open = '9999-12-31 23:59:59.999999';

START TRANSACTION;
SET @sim_now = '2026-06-10 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T4a: Lindqvist signs for EAS');
SET @tx_id = LAST_INSERT_ID();
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, tx_from, tx_id)
VALUES (70, 4, 'PERMANENT', 260000.00, '2026-06-10', @sim_now, @tx_id);
COMMIT;

START TRANSACTION;
SET @sim_now = '2026-06-11 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T4b: correction, Lindqvist salary is 290000');
SET @tx_id = LAST_INSERT_ID();
UPDATE contract_version
SET tx_to = @sim_now
WHERE player_id = 70 AND club_id = 4
  AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, tx_from, tx_id)
VALUES (70, 4, 'PERMANENT', 290000.00, '2026-06-10', @sim_now, @tx_id);
COMMIT;

START TRANSACTION;
SET @sim_now = '2026-06-12 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T4c: Hansen signs for SOU');
SET @tx_id = LAST_INSERT_ID();
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, tx_from, tx_id)
VALUES (69, 6, 'PERMANENT', 240000.00, '2026-06-12', @sim_now, @tx_id);
COMMIT;
