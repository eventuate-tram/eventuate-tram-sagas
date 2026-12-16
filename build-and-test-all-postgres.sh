#! /bin/bash

set -e

export SPRING_PROFILES_ACTIVE=postgres

./_build-and-test-all.sh postgresKafka "$@"