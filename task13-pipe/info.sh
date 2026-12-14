#!/usr/bin/env bash
# info.sh — выводит контрольную сумму артефакта
# Пароль задаётся через окружение, чтобы не хранить его в репозитории:
PASSWORD="${ARTIFACTORY_PASSWORD:?Set ARTIFACTORY_PASSWORD}"

curl -s -u "admin:$PASSWORD" \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep "sha256" | cut -d'"' -f4 | sort -u
