# 환경을 통일하라

## 정의

팀 전체가 동일한 개발 환경을 사용.

## 이유

- 환경 차이로 인한 예측 불가능한 오류 방지
- "내 컴퓨터에서는 되는데" 문제 해결
- 디버깅과 문제 해결 시간 단축
- 팀원 간 일관된 개발 경험 보장

## 적용

### ✅ 좋은 예

```text
// Good: Unified environment
environment_config {
    node_version: "18.16.0"
    npm_version: "9.5.1"
    database: "PostgreSQL 15.2"
    os: "Ubuntu 22.04 LTS"
}

// Docker configuration
FROM node:18.16.0-alpine
WORKDIR /app
COPY package-lock.json .
RUN npm ci --only=production
```

### ❌ 나쁜 예

```text
// Bad: Inconsistent environments
// Developer A: Node 16.x on Windows
// Developer B: Node 18.x on Mac
// Production: Node 14.x on Linux

// No version specification
npm install some-package  // Gets different versions

// "It works on my machine"
```

## 관련 원칙

- [글로벌 표준을 따르라](./follow-global-standards.md)
- [규칙을 준수하라](./follow-rules.md)
