#!/bin/sh
# Minimal Maven Wrapper: downloads Maven on first run, then delegates to it.
set -e
MAVEN_VERSION="3.9.11"
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
DIST_DIR="${HOME}/.m2/wrapper/dists/apache-maven-${MAVEN_VERSION}"
MVN_HOME="${DIST_DIR}/apache-maven-${MAVEN_VERSION}"
URL="https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/${MAVEN_VERSION}/apache-maven-${MAVEN_VERSION}-bin.tar.gz"

if [ ! -x "${MVN_HOME}/bin/mvn" ]; then
  echo "Downloading Maven ${MAVEN_VERSION}..."
  mkdir -p "${DIST_DIR}"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "${URL}" -o "${DIST_DIR}/maven.tar.gz"
  else
    wget -q "${URL}" -O "${DIST_DIR}/maven.tar.gz"
  fi
  tar -xzf "${DIST_DIR}/maven.tar.gz" -C "${DIST_DIR}"
  rm -f "${DIST_DIR}/maven.tar.gz"
fi

export MAVEN_PROJECTBASEDIR="${BASE_DIR}"
exec "${MVN_HOME}/bin/mvn" "$@"
