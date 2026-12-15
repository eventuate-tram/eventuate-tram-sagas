# shellcheck shell=bash
# Sourced by the CircleCI jobs that build, test or publish the multi-arch MySQL image

export MULTI_ARCH_TAG=test-build-${CIRCLE_SHA1?}

export MYSQL_MULTI_ARCH_IMAGE=eventuateio/eventuate-tram-sagas-mysql:$MULTI_ARCH_TAG
