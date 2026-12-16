#! /bin/bash

set -e

export SPRING_PROFILES_ACTIVE=ActiveMQ

./_build-and-test-all.sh mysqlActivemq "$@"