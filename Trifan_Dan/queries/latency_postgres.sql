-- Propagation delay, run on DBMS2
SELECT count(*) AS n,
       round(percentile_cont(0.5) WITHIN GROUP
           (ORDER BY extract(epoch FROM arrived - sent) * 1000)::numeric, 1) AS median_ms,
       round(max(extract(epoch FROM arrived - sent) * 1000)::numeric, 1) AS max_ms
FROM latency_probe;
