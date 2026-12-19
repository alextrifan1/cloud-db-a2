-- 10_target_schema.sql: football league replica (DBMS2, PostgreSQL 17)
-- Translated from db/mariadb/init/10_schema.sql. No data: the sink writes it.
-- Runs once, in the database "target", created by the container.
--
-- Rules:
--   keys        come from the source, never generated here
--   timestamps  TIMESTAMP(6), without time zone
--   decimals    same precision and scale
--   ENUM        VARCHAR + CHECK
--   CHECKs      kept, a bad row stops the sink
--   FKs         none: each table has its own topic, so a child row
--               can arrive before its parent


-- ---------- helper tables ----------

CREATE TABLE tx_registry
(
    tx_id   BIGINT       NOT NULL,
    tx_time TIMESTAMP(6) NOT NULL,
    author  VARCHAR(100) NOT NULL,
    reason  VARCHAR(500) NOT NULL,
    PRIMARY KEY (tx_id)
);

CREATE TABLE season_period
(
    period_id  INT         NOT NULL,
    name       VARCHAR(50) NOT NULL,
    start_date DATE        NOT NULL, -- included
    end_date   DATE        NOT NULL, -- excluded
    PRIMARY KEY (period_id),
    UNIQUE (name),
    CHECK (start_date < end_date)
);


-- ---------- anchors ----------

CREATE TABLE club
(
    club_id    INT     NOT NULL,
    short_code CHAR(3) NOT NULL,
    PRIMARY KEY (club_id),
    UNIQUE (short_code)
);

CREATE TABLE player
(
    player_id  INT         NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    birth_date DATE        NOT NULL,
    PRIMARY KEY (player_id)
);

CREATE TABLE coach
(
    coach_id   INT         NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    PRIMARY KEY (coach_id)
);


-- ---------- version tables (bitemporal) ----------

CREATE TABLE club_version
(
    version_id BIGINT         NOT NULL,
    club_id    INT            NOT NULL,
    name       VARCHAR(100)   NOT NULL,
    budget_eur NUMERIC(14, 2) NOT NULL,
    valid_from DATE           NOT NULL,
    valid_to   DATE           NOT NULL DEFAULT '9999-12-31',
    tx_from    TIMESTAMP(6)   NOT NULL,
    tx_to      TIMESTAMP(6)   NOT NULL DEFAULT '9999-12-31 23:59:59.999999',
    tx_id      BIGINT         NOT NULL,
    PRIMARY KEY (version_id),
    CHECK (budget_eur >= 0),
    CHECK (valid_from < valid_to),
    CHECK (tx_from < tx_to)
);

CREATE TABLE contract_version
(
    version_id    BIGINT         NOT NULL,
    player_id     INT            NOT NULL,
    club_id       INT            NOT NULL,
    contract_type VARCHAR(9)     NOT NULL, -- ENUM on the source
    salary_eur    NUMERIC(12, 2) NOT NULL,
    valid_from    DATE           NOT NULL,
    valid_to      DATE           NOT NULL DEFAULT '9999-12-31',
    tx_from       TIMESTAMP(6)   NOT NULL,
    tx_to         TIMESTAMP(6)   NOT NULL DEFAULT '9999-12-31 23:59:59.999999',
    tx_id         BIGINT         NOT NULL,
    PRIMARY KEY (version_id),
    CHECK (contract_type IN ('PERMANENT', 'LOAN')),
    CHECK (salary_eur > 0),
    CHECK (valid_from < valid_to),
    CHECK (tx_from < tx_to)
);

CREATE INDEX ix_contract_asof ON contract_version (player_id, tx_to, valid_from);
CREATE INDEX ix_contract_club_asof ON contract_version (club_id, tx_to, valid_from);

CREATE TABLE head_coach_version
(
    version_id BIGINT       NOT NULL,
    club_id    INT          NOT NULL,
    coach_id   INT          NOT NULL,
    valid_from DATE         NOT NULL,
    valid_to   DATE         NOT NULL DEFAULT '9999-12-31',
    tx_from    TIMESTAMP(6) NOT NULL,
    tx_to      TIMESTAMP(6) NOT NULL DEFAULT '9999-12-31 23:59:59.999999',
    tx_id      BIGINT       NOT NULL,
    PRIMARY KEY (version_id),
    CHECK (valid_from < valid_to),
    CHECK (tx_from < tx_to)
);

CREATE INDEX ix_coach_asof ON head_coach_version (club_id, tx_to, valid_from);


-- ---------- latency probe (step 4) ----------
-- "arrived" is filled by this server, in UTC, when the sink writes the row

CREATE TABLE latency_probe
(
    id      INT          NOT NULL,
    sent    TIMESTAMP(6) NOT NULL,
    arrived TIMESTAMP(6) NOT NULL DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'),
    PRIMARY KEY (id)
);
