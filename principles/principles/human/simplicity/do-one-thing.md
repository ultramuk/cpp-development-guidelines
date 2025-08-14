# 한 번에 한 가지만 처리하라

## 정의

함수, 메서드, 모듈은 한 번에 하나의 작업만 수행.

## 이유

- 코드 이해도 향상
- 테스트 작성 용이
- 재사용성 증가
- 디버깅 단순화
- 부작용 최소화

## 적용

### ✅ 좋은 예

```text
// Single responsibility functions
function calculateTax(amount, rate) {
    // Only calculates tax
    return amount * rate
}

function formatCurrency(amount) {
    // Only formats money display
    return '$' + amount.toFixed(2)
}

function validateEmail(email) {
    // Only validates email format
    return email.includes('@') && email.includes('.')
}

// Clear separation of concerns
class UserValidator {
    validate(user) {
        // Only validation logic
        return user.name && user.email
    }
}
```

### ❌ 나쁜 예

```text
// Doing too many things
function processUser(userData) {
    // Validates data
    validateUserData(userData)
    // Saves to database
    saveToDatabase(userData)
    // Sends welcome email
    sendWelcomeEmail(userData.email)
    // Updates analytics
    trackUserRegistration(userData)
    // Logs activity
    logUserActivity('registration', userData)
    // Too many responsibilities!
}

// Mixed concerns
class OrderProcessor {
    process(order) {
        calculateTotal(order)     // Math
        validatePayment(order)    // Validation
        updateInventory(order)    // Database
        sendConfirmation(order)   // Email
        generateInvoice(order)    // Document
        // Should be separate classes
    }
}
```

## 관련 원칙

- [필요한 것만 만들어라](./build-only-what-needed.md)
- [파일당 하나의 컴포넌트만 작성하라](./one-component-per-file.md)
- [모든 것에 책임과 역할을 정의하라](../maintainability/define-responsibilities.md)
