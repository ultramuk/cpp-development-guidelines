# 코드로 설명하라

## 정의

주석 대신 코드 자체가 의도와 동작을 설명.

## 이유

- 주석은 코드와 동기화되지 않아 거짓말이 됨
- 코드는 항상 진실을 말함
- 주석 유지보수 부담 제거
- 코드 품질 자체가 향상됨
- 컴파일러가 검증 가능

## 적용

### ✅ 좋은 예

```pseudocode
// Extract meaningful functions instead of comments
function isEligibleForDiscount(age, membershipLevel) {
    return age >= 65 || membershipLevel == "GOLD"
}

// Use descriptive variable names
daysUntilExpiration = 30
maxRetryAttempts = 3
minimumPasswordLength = 8

// Extract conditions to named variables
isWeekend = (day == 'SAT' || day == 'SUN')
if (isWeekend) {
    applyWeekendRates()
}

// Self-documenting business logic
if (isEligibleForDiscount(user.age, user.membership)) {
    applyDiscount(order)
}
```

### ❌ 나쁜 예

```pseudocode
// Comments that explain unclear code
// Check if user is 65 or older for senior discount
if (a >= 65) {                    // age should be clear from variable name
    applyDiscount()
}

// Magic numbers require comments
expire(30)                        // 30 what? days? minutes?
setLimit(5)                       // 5 what? why 5?

// Cryptic conditions need explanation
// Check if weekend (0=Sunday, 6=Saturday)
if (d == 6 || d == 0) {          // code should be self-evident
    useWeekendPricing()
}

// Comments that lie or become outdated
// Calculates monthly fee (actually calculates daily fee)
calculateFee()
```

## 관련 원칙

- [의도를 드러내는 이름을 사용하라](./use-intention-revealing-names.md)
- [명시적으로 표현하라](./be-explicit.md)
- [복잡한 조건을 명시적으로 관리하라](./manage-complex-conditions.md)
