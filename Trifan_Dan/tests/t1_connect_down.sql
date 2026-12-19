-- Test 1: three transactions written while Connect is stopped.
USE football_bt;
SET time_zone = '+00:00';
SET @valid_open = '9999-12-31';
SET @tx_open = '9999-12-31 23:59:59.999999';

START TRANSACTION;
SET @sim_now = '2026-06-01 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T1a: Ward signs for NOR');
SET @tx_id = LAST_INSERT_ID();
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, tx_from, tx_id)
VALUES (68, 1, 'PERMANENT', 300000.00, '2026-06-01', @sim_now, @tx_id);
COMMIT;

START TRANSACTION;
SET @sim_now = '2026-06-02 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T1b: Hansen signs for RIV');
SET @tx_id = LAST_INSERT_ID();
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, tx_from, tx_id)
VALUES (69, 2, 'PERMANENT', 280000.00, '2026-06-02', @sim_now, @tx_id);
COMMIT;

START TRANSACTION;
SET @sim_now = '2026-06-03 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T1c: correction, Ward salary is 350000');
SET @tx_id = LAST_INSERT_ID();
UPDATE contract_version
SET tx_to = @sim_now
WHERE player_id = 68 AND club_id = 1
  AND tx_to = @tx_open AND valid_to = @valid_open;
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, tx_from, tx_id)
VALUES (68, 1, 'PERMANENT', 350000.00, '2026-06-01', @sim_now, @tx_id);
COMMIT;
