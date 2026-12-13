#! /bin/bash

set -e

export SPRING_PROFILES_ACTIVE=postgres
export database=postgres
export target=postgres

./_build-and-test-all.sh