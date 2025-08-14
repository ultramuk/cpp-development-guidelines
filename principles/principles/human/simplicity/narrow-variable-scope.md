# 가장 좁은 범위에서 변수를 선언하라

## 정의

변수는 사용되는 곳에 최대한 가깝게, 가장 좁은 범위에서 선언.

## 이유

- 변수 추적 용이
- 메모리 효율성
- 부작용 최소화
- 코드 이해도 향상
- 리팩토링 안전성

## 적용

### ✅ 좋은 예

```text
// Variables declared close to usage
function processOrder(order) {
    for (const item of order.items) {
        const price = item.price      // Used only in loop
        const tax = price * 0.1       // Used only in loop
        const total = price + tax     // Used only in loop
    }
}

// Block scope when needed
if (user.isActive) {
    const sessionToken = generateToken()  // Only in this block
    authenticateUser(sessionToken)
}

// Immediate initialization
const result = performCalculation()  // Declare when ready
```

### ❌ 나쁜 예

```text
// Variables declared too early
function processData() {
    let i, j, temp, result, flag, counter  // All at top
    // 100 lines of other code...

    for (i = 0; i < items.length; i++) {  // Finally used here
        temp = items[i]
        // ...
    }
}

// Unnecessary wide scope
let globalCounter = 0  // Function scope would suffice
function updateCount() {
    globalCounter++
}

// Premature declaration
const expensiveData = loadLargeDataset()  // Loaded early
// 50 lines of unrelated code...
processData(expensiveData)  // Finally used
```

## 관련 원칙

- [전역변수를 사용하지 마라](./avoid-global-variables.md)
- [필요한 것만 노출하라](../maintainability/expose-only-necessary.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
