#! /bin/bash

set -e

VARIANT=${1?"usage: $0 <variant> [gradle arguments...]"}
shift
# Capitalised without Bash 4's ${VARIANT^}, so that it works with macOS's Bash 3.2
VARIANT_TASK=test$(echo "${VARIANT:0:1}" | tr '[:lower:]' '[:upper:]')${VARIANT:1}

GRADLE_ARGS=("$@")

function compose() {
  ./gradlew "${VARIANT}Compose$1"
}

./gradlew ${GRADLE_ARGS[@]+"${GRADLE_ARGS[@]}"} testClasses

compose Down
compose Up

./gradlew ${GRADLE_ARGS[@]+"${GRADLE_ARGS[@]}"} build -x test "$VARIANT_TASK"

if [ "$VARIANT" = mysqlKafka ] ; then
  # Only orders-and-customers-spring-reactive opts into this variant, and its tests need this schema
  compose Down
  compose Up
  ./mysql-cli.sh -i < schema-for-testing-reactive-framework.sql
  ./gradlew ${GRADLE_ARGS[@]+"${GRADLE_ARGS[@]}"} "${VARIANT_TASK}Reactive"
fi

if [ "$VARIANT" != mysqlActivemq ] ; then
  # Read by the compose files
  export USE_DB_ID=true
  export EVENTUATE_OUTBOX_ID=1

  compose Down
  compose Up

  ./gradlew ${GRADLE_ARGS[@]+"${GRADLE_ARGS[@]}"} "${VARIANT_TASK}DbId"
fi

compose Down
