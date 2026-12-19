-- Test 3: delete one version row on purpose (T1b: Hansen at RIV).
-- Needs test 1. Assignment 1 forbids this: a retraction must close tx_to.
USE football_bt;
DELETE FROM contract_version WHERE player_id = 69 AND club_id = 2;
SELECT ROW_COUNT() AS deleted_rows;
