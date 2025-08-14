# 불변성을 선호하라

## 정의

가능한 한 변경 불가능한(immutable) 데이터와 구조를 사용하여 상태 변경 최소화.

## 이유

- 예측 가능한 동작
- 동시성 안전성
- 디버깅 용이
- 부작용 방지
- 함수형 프로그래밍 가능

## 적용

### ✅ 좋은 예

```text
// Immutable data structures
immutable class Point:
    x: Number
    y: Number

    // Return new instance instead of modifying
    function move(dx, dy) -> Point:
        return new Point(x + dx, y + dy)

// Immutable operations
function processOrder(order):
    // Don't modify original
    updatedOrder = order.copy()
    updatedOrder.status = "processed"
    updatedOrder.processedAt = now()

    // Original order unchanged
    return updatedOrder

// Immutable collections
function addItem(list, item):
    // Create new list with item
    return [...list, item]
    // Original list unchanged
```

### ❌ 나쁜 예

```text
// Mutable state - problematic
class UserAccount:
    balance: Number  // Mutable field

    function withdraw(amount):
        // Direct mutation - race condition risk
        balance = balance - amount

    function deposit(amount):
        // Another thread could interfere
        balance = balance + amount

// Global mutable state
global settings = {}

function updateSettings(key, value):
    // Modifying global state
    settings[key] = value
    // Who else is reading/writing?
```

## 관련 원칙

- [전역변수를 사용하지 마라](../simplicity/avoid-global-variables.md)
- [한 번에 한 가지만 처리하라](../simplicity/do-one-thing.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
