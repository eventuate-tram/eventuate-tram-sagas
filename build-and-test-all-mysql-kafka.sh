#! /bin/bash -e

# In CircleCI, set-multi-arch-image-env-vars.sh sets MYSQL_MULTI_ARCH_IMAGE to the image that the
# build-multi-arch-image-mysql job pushed, and that image is tested. Otherwise, the image is built locally.
if [ -z "$MYSQL_MULTI_ARCH_IMAGE" ] ; then
  export MYSQL_MULTI_ARCH_IMAGE=eventuateio/eventuate-tram-sagas-mysql:local-build
  docker build -t "$MYSQL_MULTI_ARCH_IMAGE" \
    --build-arg EVENTUATE_COMMON_DATABASE_VERSION="$(sed -n 's/^eventuateCommonDatabaseImageVersion=//p' gradle.properties)" \
    mysql
fi

export database=mysql
export target=mysql

./_build-and-test-all.sh
