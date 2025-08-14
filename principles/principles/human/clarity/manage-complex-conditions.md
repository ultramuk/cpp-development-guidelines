# 복잡한 조건을 명시적으로 관리하라

## 정의

복잡한 조건은 명확한 이름의 변수나 함수로 분리.

## 이유

- 비즈니스 로직 이해도 향상
- 조건별 의미 파악 용이
- 테스트 가능성 증가
- 재사용성 향상
- 실수 방지

## 적용

### ✅ 좋은 예

```pseudocode
// Break complex conditions into named variables
isWeekend = (day == 'SAT' || day == 'SUN')
isHoliday = holidays.includes(date)
isPeakHour = (hour >= 18 && hour <= 21)
isSpecialRate = isWeekend || isHoliday || isPeakHour

// Extract business logic into functions
function isEligibleForPromotion(user) {
    hasMinimumPurchases = (user.purchaseCount >= 10)
    isActiveMember = (user.lastLoginDays < 30)
    hasGoodCredit = (user.creditScore > 700)

    return hasMinimumPurchases && isActiveMember && hasGoodCredit
}

// Use guard clauses for early returns
function processOrder(order) {
    if (!order) return                    // no order to process
    if (!order.items.length) return      // empty order
    if (order.status != 'PENDING') return // already processed

    // main processing logic here
    calculateTotal(order)
    chargeCustomer(order)
}
```

### ❌ 나쁜 예

```pseudocode
// All conditions crammed into one line - unreadable
if ((day == 'SAT' || day == 'SUN' || holidays.includes(date)) &&
    hour >= 18 && hour <= 21 && user.type == 'PREMIUM') {
    applySpecialRate()  // what triggers this rate?
}

// Deeply nested conditions create pyramid of doom
if (user) {
    if (user.age >= 18) {
        if (user.verified) {
            if (user.balance > 0) {
                processPayment()  // buried logic
            }
        }
    }
}

// Magic numbers and cryptic conditions
if (x > 5 && y < 10 && z % 2 == 0 && flag & 0x04) {
    doSomething()  // what do these numbers mean?
}
```

## 관련 원칙

- [코드로 설명하라](./explain-with-code.md)
- [명시적으로 표현하라](./be-explicit.md)
- [긍정문으로 작성하라](./use-positive-statements.md)
