# 코드를 더 나은 상태로 남겨라

## 정의

코드를 수정할 때마다 이전보다 조금이라도 더 나은 상태로 만듦.

## 이유

- 점진적 품질 향상
- 기술 부채 감소
- 팀 문화 개선
- 코드 소유권 의식
- 지속 가능한 개발

## 적용

### ✅ 좋은 예

```text
// Small improvements while working
function updateUser(userId, data):
    // Fixed: was getUserById_old
    user = getUserById(userId)  // Better naming

    // Added: validation that was missing
    if not isValidUserData(data):
        return error("Invalid user data")

    // Refactored: extracted magic number
    MAX_NAME_LENGTH = 100  // Was hardcoded as 100
    if data.name.length > MAX_NAME_LENGTH:
        return error("Name too long")

    // Cleaned: removed commented old code
    user.update(data)

    // Added: proper error handling
    return success(user)

// Boy Scout Rule checklist:
// ✓ Renamed confusing variables
// ✓ Added missing validation
// ✓ Extracted magic numbers
// ✓ Removed dead code
// ✓ Added error handling
```

### ❌ 나쁜 예

```text
// Making code worse
function processOrder(order):
    // Just copy-pasting because deadline
    // Same code as in processInvoice()...

    // Quick hack - will fix later (never happens)
    global.tempOrderData = order

    // Commenting out instead of removing
    // validateOrder(order)
    // checkInventory(order)

    // Making it more complex
    if order.type == "A" or (order.type == "B" and order.urgent):
        if order.customer.vip or order.amount > 1000:
            // Nested complexity keeps growing...

// Ignoring improvements:
// "Not my code, not my problem"
// "Just fix the bug, don't refactor"
// "Someone else will clean it up"
```

## 관련 원칙

- [지속적으로 개선하라](./improve-continuously.md)
- [겸손하게 소통하라](./communicate-humbly.md)
- [가독성을 최우선으로 하라](../readability-first.md)
