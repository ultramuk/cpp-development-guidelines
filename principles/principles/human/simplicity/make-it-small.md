# 가능한 작게 만들어라

## 정의

함수, 클래스, 모듈을 가능한 작고 집중된 단위로 유지.

## 이유

- 이해하기 쉬움
- 테스트 용이
- 재사용성 향상
- 버그 발생 감소
- 수정 영향 최소화

## 적용

### ✅ 좋은 예

```text
// Small function with single responsibility
function validateEmail(email):
    return matches(email, emailPattern)

// Small class with focused purpose
class Temperature:
    celsius: number

    function getFahrenheit():
        return celsius * 9/5 + 32
```

### ❌ 나쁜 예

```text
// Large function with multiple responsibilities
function processUserData():
    // Validate user input
    // Transform data format
    // Save to database
    // Send notifications
    // Generate reports
    // Log activities
    // ... 300 lines of mixed concerns

// Bloated class doing everything
class UserManager:
    // Authentication methods
    // Authorization methods
    // Profile management
    // Settings management
    // Notification handling
    // ... 50+ methods, 2000+ lines
```

## 관련 원칙

- [한 번에 한 가지만 처리하라](./do-one-thing.md)
- [모든 것에 책임과 역할을 정의하라](../maintainability/define-responsibilities.md)
- [필요한 것만 만들어라](./build-only-what-needed.md)
