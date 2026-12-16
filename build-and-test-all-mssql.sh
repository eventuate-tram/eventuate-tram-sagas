#! /bin/bash

set -e

export SPRING_PROFILES_ACTIVE=mssql

./_build-and-test-all.sh mssqlKafka "$@"