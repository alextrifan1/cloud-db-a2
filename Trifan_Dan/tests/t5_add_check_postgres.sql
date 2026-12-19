-- Test 5, on DBMS2: a CHECK stricter than the source's.
-- NOT VALID: the rows already there (valid_from in 2025) are not checked, new writes are.
ALTER TABLE contract_version
    ADD CONSTRAINT ck_test5 CHECK (valid_from >= DATE '2026-01-01') NOT VALID;
