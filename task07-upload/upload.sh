#!/usr/bin/env bash
# upload.sh — публикация готового архива в Artifactory
# Пароль задаётся через окружение, чтобы не хранить его в репозитории:
PASSWORD="${ARTIFACTORY_PASSWORD:?Set ARTIFACTORY_PASSWORD}"
VERSION="1.0.0"

curl -u "admin:$PASSWORD" -T myapp-$VERSION.tar.gz \
  http://localhost:8081/artifactory/myapp-local/myapp/$VERSION/myapp-$VERSION.tar.gz
