# 기계가 할 수 있는 일은 기계에게 맡겨라

## 정의

반복적이고 자동화 가능한 작업은 기계가 처리.

## 이유

- 사람은 창의적 문제 해결에 집중해야 함
- 기계적 작업에 인간의 시간과 에너지 낭비는 비효율적
- 기계의 장점:
  - 실수하지 않음
  - 지치지 않음
  - 일관성 유지

## 적용

### ✅ 좋은 예

```text
// Good: Machine handles repetitive tasks
automation_config {
    format_on_save: true
    run_tests_on_commit: true
    auto_deploy_on_merge: true
    dependency_updates: automated
}

// Human focuses on creative work
function calculateOptimalRoute(destinations) {
    // Business logic and algorithm design
    // Creative problem solving
}
```

### ❌ 나쁜 예

```text
// Bad: Human doing mechanical work
function createUser() {
    // Manually copying boilerplate code
    user.id = generateId()
    user.createdAt = new Date()
    user.updatedAt = new Date()
    user.version = 1
    // ... repetitive pattern for every entity
}

// Manual deployment: ssh server && git pull && restart
```

## 관련 원칙

- [포매팅을 자동화하라](./automate-formatting.md)
- [정적 검증을 활용하라](./use-static-analysis.md)
- [테스트로 동적 검증하라](./test-dynamically.md)
