# 필요한 것만 만들어라

## 정의

실제로 필요한 기능만 구현, 추측 기반 개발 금지.

## 이유

- 불필요한 복잡성 방지
- 개발 시간 단축
- 유지보수 부담 감소
- 코드베이스 간결 유지
- 실제 요구사항에 집중

## 적용

### ✅ 좋은 예

```text
// Build minimal viable functionality
class UserService {
    createUser(name, email) {
        // Only essential fields
        return { id: generateId(), name, email }
    }

    // Add features when actually needed
    // NOT implementing: avatars, preferences, etc.
}

// YAGNI principle
function processOrder(items) {
    // Handle current requirements only
    return calculateTotal(items)
    // Don't build for "what if" scenarios
}
```

### ❌ 나쁜 예

```text
// Over-engineering
class ConfigManager {
    // 5 formats but only using JSON
    parseXML(data) { ... }
    parseYAML(data) { ... }
    parseJSON(data) { ... }  // Only this is used
    parseTOML(data) { ... }
    parseINI(data) { ... }
}

// Speculative features
class User {
    // 20 fields "for future use"
    name, email, avatar, theme, language,
    timezone, notifications, permissions,
    preferences, settings, metadata...
    // Only name and email are actually used
}
```

## 관련 원칙

- [한 번에 한 가지만 처리하라](./do-one-thing.md)
- [필요한 것만 최적화하라](./optimize-only-what-needed.md)
- [필요한 것만 노출하라](../maintainability/expose-only-necessary.md)
