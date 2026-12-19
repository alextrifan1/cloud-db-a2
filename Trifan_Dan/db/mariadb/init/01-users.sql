-- 01-users.sql: CDC user for Debezium (lab passwords only)
-- the database football_bt and the user app are created by the image
-- from MARIADB_DATABASE / MARIADB_USER in docker-compose.yml

CREATE USER IF NOT EXISTS 'debezium'@'%' IDENTIFIED BY 'dbz';

-- SELECT             read the tables during the snapshot
-- RELOAD             FLUSH TABLES WITH READ LOCK, for a consistent snapshot
-- SHOW DATABASES     list the databases
-- REPLICATION SLAVE  read the binary log
-- BINLOG MONITOR     read the binlog position (REPLICATION CLIENT in MySQL)
GRANT SELECT, RELOAD, SHOW DATABASES, REPLICATION SLAVE, BINLOG MONITOR
    ON *.* TO 'debezium'@'%';
