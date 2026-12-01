#!/usr/bin/env bash
# Usage: ./run.sh <day> [example]
set -euo pipefail
cd "$(dirname "$0")"
day=$(printf '%02d' "$((10#${1:?usage: ./run.sh <day> [example]}))")
input="inputs/day$day${2:+.$2}.txt"
[[ -f $input ]] || { echo "missing $input" >&2; exit 1; }
export PGHOST=127.0.0.1 PGPORT=54320 PGUSER=aoc PGPASSWORD=aoc PGDATABASE=aoc

psql -q -v ON_ERROR_STOP=1 <<SQL
SET client_min_messages = warning;
DROP TABLE IF EXISTS input;
CREATE TABLE input (line_no bigserial PRIMARY KEY, line text NOT NULL);
\copy input(line) FROM '$input' WITH (FORMAT csv, DELIMITER E'\x01', QUOTE E'\x02', NULL E'\x03')
SQL

time psql -v ON_ERROR_STOP=1 -P footer=off -f "day$day.sql"
