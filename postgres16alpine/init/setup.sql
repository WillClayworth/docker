CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

--Create the utility database
CREATE DATABASE redgatemonitor;
 
--Create the user with basic monitoring permissions
CREATE USER redgatemonitor WITH PASSWORD 'redgatemonitor';
GRANT pg_monitor TO redgatemonitor;
GRANT ALL PRIVILEGES ON DATABASE redgatemonitor TO redgatemonitor;

-- Connect to the redgatemonitor database
\c redgatemonitor

CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
CREATE EXTENSION IF NOT EXISTS file_fdw;
CREATE SERVER sqlmonitor_file_server FOREIGN DATA WRAPPER file_fdw;
GRANT pg_read_server_files TO redgatemonitor;
GRANT EXECUTE ON FUNCTION pg_catalog.pg_current_logfile(text) TO redgatemonitor;
GRANT USAGE ON FOREIGN SERVER sqlmonitor_file_server TO redgatemonitor;
GRANT ALL PRIVILEGES ON SCHEMA public TO redgatemonitor;

GRANT pg_read_all_data TO redgatemonitor;