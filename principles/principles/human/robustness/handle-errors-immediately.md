# 에러를 즉시 처리하라

## 정의

에러가 발생한 지점에서 즉시 처리하거나, 명확한 이유와 함께 상위로 전파.

## 이유

- 문제 원인 추적 용이
- 에러 전파 최소화
- 빠른 실패 원칙
- 디버깅 효율성
- 시스템 상태 일관성

## 적용

### ✅ 좋은 예

```text
// Handle errors at point of occurrence
function readConfiguration(path):
    file = openFile(path)
    if file is error:
        log("Cannot open config file: " + path)
        return error("Configuration not found")

    data = parseJSON(file)
    if data is error:
        log("Invalid JSON in config: " + path)
        closeFile(file)
        return error("Configuration format invalid")

    closeFile(file)
    return data

// Check and handle immediately
function processUserData(userId):
    user = getUser(userId)
    if user is null:
        return error("User not found: " + userId)

    // Continue only if no error
    return transform(user)
```

### ❌ 나쁜 예

```text
// Delayed error handling - problematic
function processMultipleSteps():
    error = null

    // Step 1
    result1 = doStep1()
    if result1 is error:
        error = result1  // Save for later?

    // Step 2 - continues despite error
    result2 = doStep2()

    // Much later...
    if error is not null:
        // Which step failed? Context lost
        handle(error)

// Hiding errors
function loadData():
    try:
        return readFile("data.json")
    catch:
        return {}  // Silent failure, returns empty
```

## 관련 원칙

- [실패를 명시적으로 처리하라](./handle-failures-explicitly.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
- [인터페이스를 먼저 설계하라](./design-interface-first.md)
