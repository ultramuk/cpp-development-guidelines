# 전역변수를 사용하지 마라

## 정의

전역 범위의 변수 사용을 피하고 명시적인 의존성 전달 선호.

## 이유

- 예측 불가능한 부작용 방지
- 테스트 어려움 해소
- 동시성 문제 방지
- 코드 결합도 감소
- 디버깅 복잡성 감소

## 적용

### ✅ 좋은 예

```text
// Parameter passing instead of globals
function processData(data, config, logger) {
    // All dependencies passed explicitly
    logger.info('Processing data...')
    return transform(data, config)
}

// Module scope encapsulation
class ConfigManager {
    private state = {}

    getConfig() {
        return copy(this.state)  // Controlled access
    }
}
```

### ❌ 나쁜 예

```text
// Global pollution
var currentUser = null  // Global scope
var appConfig = {}      // Shared mutable state
window.userData = {}    // Browser global

// Hidden dependencies
function calculate() {
    // Where do these come from?
    return globalRate * globalValue
}

// Global state mutation
function processLogin(user) {
    currentUser = user      // Side effect
    isAuthenticated = true  // Another global
}
```

## 관련 원칙

- [가장 좁은 범위에서 변수를 선언하라](./narrow-variable-scope.md)
- [의존성을 명시적으로 선언하라](../maintainability/declare-dependencies-explicitly.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
