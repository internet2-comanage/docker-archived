#!/bin/bash

set -e

show_help() {
    echo "Usage: $0 [option...]" >&2
    echo
    echo "  -d, --docker_registry   Docker registry to push into"
    echo "  -h, --help              show this usage message"
    echo "  -m, --match_version COmanage Match version"
    echo "  -p, --push Push into Docker registry"
    echo "  -r, --registry_version  COmanage Registry version"
    echo "  --match_base_image_version"
    echo "  --match_basic_auth_image_version"
    echo "  --match_i2_base_image_version"
    echo "  --match_i2_image_version"
    echo "  --match_postgres_image_version"
    echo "  --match_shibboleth_sp_image_version"
    echo "  --registry_base_image_version"
    echo "  --registry_basic_auth_image_version"
    echo "  --registry_shibboleth_sp_image_version"
    echo "  --registry_mod_auth_openidc_image_version"
    echo "  --registry_i2_base_image_version"
    echo "  --registry_i2_image_version"
    echo "  --registry_postgres_image_version"
    echo "  --shibboleth_sp_version"
    echo "  --shibboleth_sp_base_image_version"
    echo "  --slapd_base_image_version"
    echo "  --slapd_image_version"
    echo "  --slapd_proxy_image_version"
    echo
}

# Default values.
COMANAGE_MATCH_VERSION="develop"
COMANAGE_MATCH_BASE_IMAGE_VERSION="1"
COMANAGE_MATCH_BASIC_AUTH_IMAGE_VERSION="1"
COMANAGE_MATCH_I2_BASE_IMAGE_VERSION="1"
COMANAGE_MATCH_I2_IMAGE_VERSION="1"
COMANAGE_MATCH_POSTGRES_IMAGE_VERSION="1"
COMANAGE_MATCH_SHIBBOLETH_SP_IMAGE_VERSION="1"

COMANAGE_REGISTRY_VERSION="3.2.1"
COMANAGE_REGISTRY_BASE_IMAGE_VERSION="1"
COMANAGE_REGISTRY_BASIC_AUTH_IMAGE_VERSION="1"
COMANAGE_REGISTRY_I2_BASE_IMAGE_VERSION="1"
COMANAGE_REGISTRY_I2_IMAGE_VERSION="1"
COMANAGE_REGISTRY_MOD_AUTH_OPENIDC_IMAGE_VERSION="1"
COMANAGE_REGISTRY_POSTGRES_IMAGE_VERSION="1"
COMANAGE_REGISTRY_SHIBBOLETH_SP_IMAGE_VERSION="1"
COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION="2"
COMANAGE_REGISTRY_SLAPD_IMAGE_VERSION="2"
COMANAGE_REGISTRY_SLAPD_PROXY_IMAGE_VERSION="2"

COMANAGE_SHIBBOLETH_SP_VERSION="3.0.4"
COMANAGE_SHIBBOLETH_SP_BASE_IMAGE_VERSION="1"

DOCKER_REGISTRY=

PUSH=0

POSITIONAL=()
while [[ $# -gt 0 ]]
do
key="$1"

case $key in
    -d|--docker_registry)
    DOCKER_REGISTRY="$2"
    shift # past argument
    shift # past value
    ;;
    -h|--help)
    show_help
    exit 0
    ;;
    -m|--match_version)
    COMANAGE_MATCH_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --match_base_image_version)
    COMANAGE_MATCH_BASE_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --match_basic_auth_image_version)
    COMANAGE_MATCH_BASIC_AUTH_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --match_i2_base_image_version)
    COMANAGE_MATCH_I2_BASE_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --match_i2_image_version)
    COMANAGE_MATCH_I2_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --match_postgres_image_version)
    COMANAGE_MATCH_POSTGRES_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --match_shibboleth_sp_image_version)
    COMANAGE_MATCH_SHIBBOLETH_SP_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    -p|--push)
    PUSH="1"
    shift # past argument
    shift # past value
    ;;
    -r|--registry_version)
    COMANAGE_REGISTRY_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_base_image_version)
    COMANAGE_REGISTRY_BASE_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_basic_auth_image_version)
    COMANAGE_REGISTRY_BASIC_AUTH_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_shibboleth_sp_image_version)
    COMANAGE_REGISTRY_SHIBBOLETH_SP_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_mod_auth_openidc_image_version)
    COMANAGE_REGISTRY_MOD_AUTH_OPENIDC_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_i2_base_image_version)
    COMANAGE_REGISTRY_I2_BASE_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_i2_image_version)
    COMANAGE_REGISTRY_I2_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --registry_postgres_image_version)
    COMANAGE_REGISTRY_POSTGRES_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --shibboleth_sp_version)
    COMANAGE_SHIBBOLETH_SP_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --shibboleth_sp_base_image_version)
    COMANAGE_SHIBBOLETH_SP_BASE_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --slapd_base_image_version)
    COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --slapd_image_version)
    COMANAGE_REGISTRY_SLAPD_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    --slapd_proxy_image_version)
    COMANAGE_REGISTRY_SLAPD_PROXY_IMAGE_VERSION="$2"
    shift # past argument
    shift # past value
    ;;
    *)    # unknown option
    POSITIONAL+=("$1") # save it in an array for later
    shift # past argument
    ;;
esac
done
set -- "${POSITIONAL[@]}" # restore positional parameters

declare -a inputs=(
"COMANAGE_REGISTRY_VERSION"
"COMANAGE_REGISTRY_BASE_IMAGE_VERSION"
"COMANAGE_REGISTRY_BASIC_AUTH_IMAGE_VERSION"
"COMANAGE_REGISTRY_SHIBBOLETH_SP_IMAGE_VERSION"
"COMANAGE_REGISTRY_MOD_AUTH_OPENIDC_IMAGE_VERSION"
"COMANAGE_REGISTRY_I2_BASE_IMAGE_VERSION"
"COMANAGE_REGISTRY_I2_IMAGE_VERSION"
"COMANAGE_REGISTRY_POSTGRES_IMAGE_VERSION"
"COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION"
"COMANAGE_REGISTRY_SLAPD_IMAGE_VERSION"
"COMANAGE_REGISTRY_SLAPD_PROXY_IMAGE_VERSION"
"COMANAGE_MATCH_VERSION"
"COMANAGE_MATCH_BASE_IMAGE_VERSION"
"COMANAGE_MATCH_BASIC_AUTH_IMAGE_VERSION"
"COMANAGE_MATCH_SHIBBOLETH_SP_IMAGE_VERSION"
"COMANAGE_MATCH_POSTGRES_IMAGE_VERSION"
"COMANAGE_MATCH_I2_BASE_IMAGE_VERSION"
"COMANAGE_MATCH_I2_IMAGE_VERSION"
"COMANAGE_SHIBBOLETH_SP_VERSION"
"COMANAGE_SHIBBOLETH_SP_BASE_IMAGE_VERSION"
"DOCKER_REGISTRY"
"PUSH"
)

for input in "${inputs[@]}"
do
    eval value=\$"${input}";
    echo "Using $input $value"
done

pushd comanage-registry/comanage-registry-base
TAG="${COMANAGE_REGISTRY_VERSION}-${COMANAGE_REGISTRY_BASE_IMAGE_VERSION}"
docker build \
  --build-arg COMANAGE_REGISTRY_VERSION=${COMANAGE_REGISTRY_VERSION} \
  -t comanage-registry-base:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry-base:${TAG} \
        ${DOCKER_REGISTRY}/comanage-registry-base:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry-base:${TAG}
fi
popd

pushd comanage-registry/comanage-registry-basic-auth
TAG="${COMANAGE_REGISTRY_VERSION}-basic-auth-${COMANAGE_REGISTRY_BASIC_AUTH_IMAGE_VERSION}" 
docker build \
  --build-arg COMANAGE_REGISTRY_VERSION=${COMANAGE_REGISTRY_VERSION} \
  --build-arg COMANAGE_REGISTRY_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_BASE_IMAGE_VERSION} \
  -t comanage-registry:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry:$TAG \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
popd

pushd comanage-shibboleth-sp-base
TAG="${COMANAGE_SHIBBOLETH_SP_VERSION}-${COMANAGE_SHIBBOLETH_SP_BASE_IMAGE_VERSION}"
docker build \
    -t comanage-shibboleth-sp-base:$TAG . 
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-shibboleth-sp-base:$TAG \
        ${DOCKER_REGISTRY}/comanage-shibboleth-sp-base:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-shibboleth-sp-base:$TAG
fi
popd

pushd comanage-registry/comanage-registry-shibboleth-sp
TAG="${COMANAGE_REGISTRY_VERSION}-shibboleth-sp-${COMANAGE_REGISTRY_SHIBBOLETH_SP_IMAGE_VERSION}"
docker build \
    --build-arg COMANAGE_REGISTRY_VERSION=${COMANAGE_REGISTRY_VERSION} \
    --build-arg COMANAGE_REGISTRY_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_BASE_IMAGE_VERSION} \
    --build-arg COMANAGE_REGISTRY_SHIBBOLETH_SP_VERSION=${COMANAGE_REGISTRY_SHIBBOLETH_SP_VERSION} \
    --build-arg COMANAGE_REGISTRY_SHIBBOLETH_SP_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_SHIBBOLETH_SP_BASE_IMAGE_VERSION} \
    -t comanage-registry:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry:$TAG \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
popd

pushd comanage-registry/comanage-registry-mod-auth-openidc
TAG="${COMANAGE_REGISTRY_VERSION}-mod-auth-openidc-${COMANAGE_REGISTRY_MOD_AUTH_OPENIDC_IMAGE_VERSION}" 
docker build \
    --build-arg COMANAGE_REGISTRY_VERSION=${COMANAGE_REGISTRY_VERSION} \
    --build-arg COMANAGE_REGISTRY_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_BASE_IMAGE_VERSION} \
    -t comanage-registry:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry:$TAG \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
popd

pushd comanage-registry/comanage-registry-internet2-tier-base
TAG="${COMANAGE_REGISTRY_I2_BASE_IMAGE_VERSION}"
docker build \
    -t comanage-registry-internet2-tier-base:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry-internet2-tier-base:$TAG \
        ${DOCKER_REGISTRY}/comanage-registry-internet2-tier-base:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry-internet2-tier-base:$TAG
fi
popd

pushd comanage-registry/comanage-registry-internet2-tier
TAG="${COMANAGE_REGISTRY_VERSION}-internet2-tier-${COMANAGE_REGISTRY_I2_IMAGE_VERSION}"
docker build \
    --build-arg COMANAGE_REGISTRY_VERSION=${COMANAGE_REGISTRY_VERSION} \
    --build-arg COMANAGE_REGISTRY_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_BASE_IMAGE_VERSION} \
    --build-arg COMANAGE_REGISTRY_I2_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_I2_BASE_IMAGE_VERSION} \
    -t comanage-registry:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry:$TAG \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry:$TAG
fi
popd

pushd comanage-registry/comanage-registry-postgres
TAG="${COMANAGE_REGISTRY_POSTGRES_IMAGE_VERSION}"
docker build \
    -t comanage-registry-postgres:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry-postgres:${TAG} \
        ${DOCKER_REGISTRY}/comanage-registry-postgres:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry-postgres:${TAG}
fi
popd

pushd comanage-registry/comanage-registry-slapd-base
TAG="${COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION}"
docker build \
    -t comanage-registry-slapd-base:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry-slapd-base:${TAG} \
        ${DOCKER_REGISTRY}/comanage-registry-slapd-base:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry-slapd-base:${TAG}
fi
popd

pushd comanage-registry/comanage-registry-slapd
TAG="${COMANAGE_REGISTRY_SLAPD_IMAGE_VERSION}"
docker build \
    --build-arg COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION} \
    -t comanage-registry-slapd:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match-slapd:${TAG} \
        ${DOCKER_REGISTRY}/comanage-match-slapd:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match-slapd:${TAG}
fi
popd

pushd comanage-registry/comanage-registry-slapd-proxy
TAG="${COMANAGE_REGISTRY_SLAPD_PROXY_IMAGE_VERSION}"
docker build \
    --build-arg COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION=${COMANAGE_REGISTRY_SLAPD_BASE_IMAGE_VERSION} \
    -t comanage-registry-slapd-proxy:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-registry-slapd-proxy:${TAG} \
        ${DOCKER_REGISTRY}/comanage-registry-slapd-proxy:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-registry-slapd-proxy:${TAG}
fi
popd

pushd comanage-match/comanage-match-base
TAG="${COMANAGE_MATCH_VERSION}-${COMANAGE_MATCH_BASE_IMAGE_VERSION}"
docker build \
  --build-arg COMANAGE_MATCH_VERSION=${COMANAGE_MATCH_VERSION} \
  -t comanage-match-base:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match-base:${TAG} \
        ${DOCKER_REGISTRY}/comanage-match-base:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match-base:${TAG}
fi
popd

pushd comanage-match/comanage-match-basic-auth
TAG="${COMANAGE_MATCH_VERSION}-basic-auth-${COMANAGE_MATCH_BASIC_AUTH_IMAGE_VERSION}" 
docker build \
  --build-arg COMANAGE_MATCH_VERSION=${COMANAGE_MATCH_VERSION} \
  --build-arg COMANAGE_MATCH_BASE_IMAGE_VERSION=${COMANAGE_MATCH_BASE_IMAGE_VERSION} \
  -t comanage-match:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match:$TAG \
        ${DOCKER_REGISTRY}/comanage-match:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match:$TAG
fi
popd

pushd comanage-match/comanage-match-shibboleth-sp
TAG="${COMANAGE_MATCH_VERSION}-shibboleth-sp-${COMANAGE_MATCH_SHIBBOLETH_SP_IMAGE_VERSION}"
docker build \
    --build-arg COMANAGE_MATCH_VERSION=${COMANAGE_MATCH_VERSION} \
    --build-arg COMANAGE_MATCH_BASE_IMAGE_VERSION=${COMANAGE_MATCH_BASE_IMAGE_VERSION} \
    --build-arg COMANAGE_MATCH_SHIBBOLETH_SP_VERSION=${COMANAGE_MATCH_SHIBBOLETH_SP_VERSION} \
    --build-arg COMANAGE_MATCH_SHIBBOLETH_SP_BASE_IMAGE_VERSION=${COMANAGE_MATCH_SHIBBOLETH_SP_BASE_IMAGE_VERSION} \
    -t comanage-match:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match:$TAG \
        ${DOCKER_REGISTRY}/comanage-match:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match:$TAG
fi
popd

pushd comanage-match/comanage-match-internet2-tap-base
TAG="${COMANAGE_MATCH_I2_BASE_IMAGE_VERSION}"
docker build \
    -t comanage-match-internet2-tap-base:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match-internet2-tap-base:$TAG \
        ${DOCKER_REGISTRY}/comanage-match-internet2-tap-base:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match-internet2-tap-base:$TAG
fi
popd

pushd comanage-match/comanage-match-internet2-tap
TAG="${COMANAGE_MATCH_VERSION}-internet2-tap-${COMANAGE_MATCH_I2_IMAGE_VERSION}"
docker build \
    --build-arg COMANAGE_MATCH_VERSION=${COMANAGE_MATCH_VERSION} \
    --build-arg COMANAGE_MATCH_BASE_IMAGE_VERSION=${COMANAGE_MATCH_BASE_IMAGE_VERSION} \
    --build-arg COMANAGE_MATCH_I2_BASE_IMAGE_VERSION=${COMANAGE_MATCH_I2_BASE_IMAGE_VERSION} \
    -t comanage-match:$TAG .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match:$TAG \
        ${DOCKER_REGISTRY}/comanage-match:$TAG
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match:$TAG
fi
popd

pushd comanage-match/comanage-match-postgres
TAG="${COMANAGE_MATCH_POSTGRES_IMAGE_VERSION}"
docker build \
    -t comanage-match-postgres:${TAG} .
if [[ -n "${DOCKER_REGISTRY}" ]];
then
    docker tag \
        comanage-match-postgres:${TAG} \
        ${DOCKER_REGISTRY}/comanage-match-postgres:${TAG}
fi
if [[ "${PUSH}" -ne 0 ]];
then
    docker push \
        ${DOCKER_REGISTRY}/comanage-match-postgres:${TAG}
fi
popd
