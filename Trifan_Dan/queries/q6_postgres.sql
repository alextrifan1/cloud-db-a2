-- Q6: head coach of HAR on 4 March 2026, as known at three moments.
-- Same condition as v_q6_club_as_of (04_views.sql), with the parameters
-- written here instead of in query_params. MariaDB DATETIME(6) became TIMESTAMP(6).
-- Expected: Luca Romano / Sam Kelly / Luca Romano.
SELECT k.label AS known_at,
       c.short_code AS club,
       CONCAT(co.first_name, ' ', co.last_name) AS head_coach,
       hc.valid_from, hc.valid_to, hc.tx_from, hc.tx_to
FROM (SELECT 1 AS n, 'known 10 Mar' AS label, CAST('2026-03-10 00:00:00' AS TIMESTAMP(6)) AS known_at
      UNION ALL SELECT 2, 'known 20 Mar', CAST('2026-03-20 00:00:00' AS TIMESTAMP(6))
      UNION ALL SELECT 3, 'known now', CAST('9999-12-31 00:00:00' AS TIMESTAMP(6))) AS k
         JOIN head_coach_version AS hc ON hc.tx_from <= k.known_at AND k.known_at < hc.tx_to
         JOIN coach AS co ON co.coach_id = hc.coach_id
         JOIN club AS c ON c.club_id = hc.club_id
WHERE c.short_code = 'HAR'
  AND hc.valid_from <= '2026-03-04' AND '2026-03-04' < hc.valid_to
ORDER BY k.n;
