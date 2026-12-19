-- Orphan check: one line per foreign key of DBMS1, child rows without a parent.
-- Same file on both DBMSs. Expected: 0 everywhere.
SELECT 'club_version.club_id -> club' AS foreign_key, COUNT(*) AS orphans
FROM club_version AS ch LEFT JOIN club AS pa ON pa.club_id = ch.club_id
WHERE pa.club_id IS NULL
UNION ALL
SELECT 'club_version.tx_id -> tx_registry' AS foreign_key, COUNT(*) AS orphans
FROM club_version AS ch LEFT JOIN tx_registry AS pa ON pa.tx_id = ch.tx_id
WHERE pa.tx_id IS NULL
UNION ALL
SELECT 'contract_version.player_id -> player' AS foreign_key, COUNT(*) AS orphans
FROM contract_version AS ch LEFT JOIN player AS pa ON pa.player_id = ch.player_id
WHERE pa.player_id IS NULL
UNION ALL
SELECT 'contract_version.club_id -> club' AS foreign_key, COUNT(*) AS orphans
FROM contract_version AS ch LEFT JOIN club AS pa ON pa.club_id = ch.club_id
WHERE pa.club_id IS NULL
UNION ALL
SELECT 'contract_version.tx_id -> tx_registry' AS foreign_key, COUNT(*) AS orphans
FROM contract_version AS ch LEFT JOIN tx_registry AS pa ON pa.tx_id = ch.tx_id
WHERE pa.tx_id IS NULL
UNION ALL
SELECT 'head_coach_version.club_id -> club' AS foreign_key, COUNT(*) AS orphans
FROM head_coach_version AS ch LEFT JOIN club AS pa ON pa.club_id = ch.club_id
WHERE pa.club_id IS NULL
UNION ALL
SELECT 'head_coach_version.coach_id -> coach' AS foreign_key, COUNT(*) AS orphans
FROM head_coach_version AS ch LEFT JOIN coach AS pa ON pa.coach_id = ch.coach_id
WHERE pa.coach_id IS NULL
UNION ALL
SELECT 'head_coach_version.tx_id -> tx_registry' AS foreign_key, COUNT(*) AS orphans
FROM head_coach_version AS ch LEFT JOIN tx_registry AS pa ON pa.tx_id = ch.tx_id
WHERE pa.tx_id IS NULL
ORDER BY 1;
