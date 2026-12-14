#!/usr/bin/env bash
# checked-upload.sh — загрузка с проверкой контрольной суммы на приёме
# Пароль задаётся через окружение, сумма — из вывода shasum -a 256.
PASSWORD="${ARTIFACTORY_PASSWORD:?Set ARTIFACTORY_PASSWORD}"
SUM="efe30e0db43b37b863ead62b9489449c15f9d52125282daf6a850839e44dd4cc"

curl -u "admin:$PASSWORD" \
  -H "X-Checksum-Sha256:$SUM" \
  -T myapp-1.0.1.tar.gz \
  -w "\nHTTP code: %{http_code}\n" \
  http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz
