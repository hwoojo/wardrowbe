#!/usr/bin/env bash
set -euo pipefail # 이건 예외처리라고. bash는 실패해도 그냥 명령어가 다음 게 진행되는 구조가 있는데 e는 실패하면 스크립트 종료, u는 정의되지 않은 변수 참조시 종료, o는 표준 에러를 가지고 오류가 발생한 걸 잡으면 종료라고 한다

export VERSION="${1:?배포 버전을 입력하세요}"

docker compose pull backend frontend worker image-worker

docker compose run --rm --no-deps backend alembic upgrade head

docker compose up -d --no-deps --wait \
  backend frontend worker image-worker
