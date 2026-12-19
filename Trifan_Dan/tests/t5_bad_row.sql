-- Test 5, on DBMS1: a late entry, valid from 2025. MariaDB accepts it, PostgreSQL does not.
USE football_bt;
SET time_zone = '+00:00';
SET @valid_open = '9999-12-31';
SET @tx_open = '9999-12-31 23:59:59.999999';

START TRANSACTION;
SET @sim_now = '2026-06-15 10:00:00';
INSERT INTO tx_registry (tx_time, author, reason)
VALUES (@sim_now, 'cdc_test', 'T5: late entry, Ward at WES from 1 Dec 2025');
SET @tx_id = LAST_INSERT_ID();
INSERT INTO contract_version
(player_id, club_id, contract_type, salary_eur, valid_from, valid_to, tx_from, tx_id)
VALUES (68, 5, 'PERMANENT', 200000.00, '2025-12-01', '2026-01-01', @sim_now, @tx_id);
COMMIT;
