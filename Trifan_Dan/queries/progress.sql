-- How far each database is. Same file on both DBMSs.
SELECT (SELECT COUNT(*) FROM tx_registry) AS transactions,
       (SELECT COUNT(*) FROM contract_version) AS contracts,
       (SELECT COUNT(*) FROM club_version) AS club_versions;
