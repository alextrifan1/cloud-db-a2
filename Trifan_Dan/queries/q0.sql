-- Q0: integrity violations, the body of v_integrity_violations (04_views.sql).
-- Same file on both DBMSs, run as a plain SELECT, so no view is created.
-- Expected: 0 violations.
SELECT COUNT(*) AS violations
FROM (

-- I1: two current contracts of the same player at the same club overlap.
SELECT 'I1' AS invariant, 'contract_version' AS table_name,
       a.version_id, b.version_id AS other_version_id,
       CONCAT('player ', a.player_id, ' at club ', a.club_id, ': periods overlap') AS problem
FROM contract_version AS a
         JOIN contract_version AS b
              ON  b.player_id  = a.player_id
                  AND b.club_id    = a.club_id
                  AND b.version_id > a.version_id
                  AND a.valid_from < b.valid_to
                  AND b.valid_from < a.valid_to
WHERE a.tx_to = '9999-12-31 23:59:59.999999'
  AND b.tx_to = '9999-12-31 23:59:59.999999'

UNION ALL

-- I1: two current versions of the same club overlap.
SELECT 'I1', 'club_version', a.version_id, b.version_id,
       CONCAT('club ', a.club_id, ': periods overlap')
FROM club_version AS a
         JOIN club_version AS b
              ON  b.club_id    = a.club_id
                  AND b.version_id > a.version_id
                  AND a.valid_from < b.valid_to
                  AND b.valid_from < a.valid_to
WHERE a.tx_to = '9999-12-31 23:59:59.999999'
  AND b.tx_to = '9999-12-31 23:59:59.999999'

UNION ALL

-- I1: the same coach is stored twice for the same club and time.
SELECT 'I1', 'head_coach_version', a.version_id, b.version_id,
       CONCAT('club ', a.club_id, ', coach ', a.coach_id, ': periods overlap')
FROM head_coach_version AS a
         JOIN head_coach_version AS b
              ON  b.club_id    = a.club_id
                  AND b.coach_id   = a.coach_id
                  AND b.version_id > a.version_id
                  AND a.valid_from < b.valid_to
                  AND b.valid_from < a.valid_to
WHERE a.tx_to = '9999-12-31 23:59:59.999999'
  AND b.tx_to = '9999-12-31 23:59:59.999999'

UNION ALL

-- I3: two different head coaches of one club at the same time.
SELECT 'I3', 'head_coach_version', a.version_id, b.version_id,
       CONCAT('club ', a.club_id, ': coaches ', a.coach_id, ' and ', b.coach_id, ' at the same time')
FROM head_coach_version AS a
         JOIN head_coach_version AS b
              ON  b.club_id    = a.club_id
                  AND b.coach_id  <> a.coach_id
                  AND b.version_id > a.version_id
                  AND a.valid_from < b.valid_to
                  AND b.valid_from < a.valid_to
WHERE a.tx_to = '9999-12-31 23:59:59.999999'
  AND b.tx_to = '9999-12-31 23:59:59.999999'

UNION ALL

-- I2: a contract is not fully inside the club's league membership.
-- It is covered when (1) some club version covers its first day, and
-- (2) every club version that ends inside the contract is followed
-- straight away by another one.
SELECT 'I2', 'contract_version', c.version_id, NULL,
       CONCAT('player ', c.player_id, ': contract outlives club ', c.club_id)
FROM contract_version AS c
WHERE c.tx_to = '9999-12-31 23:59:59.999999'
  AND (
    NOT EXISTS (
        SELECT 1 FROM club_version AS p
        WHERE p.club_id = c.club_id
          AND p.tx_to   = '9999-12-31 23:59:59.999999'
          AND p.valid_from <= c.valid_from AND c.valid_from < p.valid_to)
        OR EXISTS (
        SELECT 1 FROM club_version AS p
        WHERE p.club_id = c.club_id
          AND p.tx_to   = '9999-12-31 23:59:59.999999'
          AND c.valid_from < p.valid_to AND p.valid_to < c.valid_to
          AND NOT EXISTS (
            SELECT 1 FROM club_version AS q
            WHERE q.club_id = c.club_id
              AND q.tx_to   = '9999-12-31 23:59:59.999999'
              AND q.valid_from <= p.valid_to AND p.valid_to < q.valid_to))
    )

UNION ALL

-- I2: the same check for head coach spells.
SELECT 'I2', 'head_coach_version', h.version_id, NULL,
       CONCAT('coach ', h.coach_id, ': spell outlives club ', h.club_id)
FROM head_coach_version AS h
WHERE h.tx_to = '9999-12-31 23:59:59.999999'
  AND (
    NOT EXISTS (
        SELECT 1 FROM club_version AS p
        WHERE p.club_id = h.club_id
          AND p.tx_to   = '9999-12-31 23:59:59.999999'
          AND p.valid_from <= h.valid_from AND h.valid_from < p.valid_to)
        OR EXISTS (
        SELECT 1 FROM club_version AS p
        WHERE p.club_id = h.club_id
          AND p.tx_to   = '9999-12-31 23:59:59.999999'
          AND h.valid_from < p.valid_to AND p.valid_to < h.valid_to
          AND NOT EXISTS (
            SELECT 1 FROM club_version AS q
            WHERE q.club_id = h.club_id
              AND q.tx_to   = '9999-12-31 23:59:59.999999'
              AND q.valid_from <= p.valid_to AND p.valid_to < q.valid_to))
    )

) AS v;
