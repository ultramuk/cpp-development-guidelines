# 중첩보다 평면을 선택하라

## 정의

깊은 중첩 구조보다 평평한 구조를 선호하여 복잡도 감소.

## 이유

- 가독성 향상
- 인지 부하 감소
- 디버깅 용이
- 테스트 경로 단순화
- 수정 시 실수 감소

## 적용

### ✅ 좋은 예

```text
// Early return pattern
function processRequest(request):
    if request is null:
        return error("Request is null")

    if not request.isValid():
        return error("Invalid request")

    if request.size > maxSize:
        return error("Request too large")

    // Core logic with no nesting
    result = process(request)
    return success(result)

// Guard clauses
function updateUser(user, data):
    if user is null:
        return

    if not user.isActive:
        return

    if not hasPermission(user):
        return

    // Main logic at top level
    user.name = data.name
    user.email = data.email
    save(user)
```

### ❌ 나쁜 예

```text
// Deep nesting - hard to read
function handleEvent(event):
    if event is not null:
        if event.type == "click":
            if event.target exists:
                if event.target.enabled:
                    if hasPermission(event.user):
                        if validateData(event.data):
                            // 6 levels deep!
                            processEvent(event)

// Multiple nested conditions
function processSensorData():
    if sensor.initialized:
        if sensor.status == READY:
            value = sensor.read()
            if value > 0:
                if value < MAX_THRESHOLD:
                    if buffer.available:
                        if dma.ready:
                            // Too deeply nested
                            store(value)
```

## 관련 원칙

- [복잡한 조건을 명시적으로 관리하라](../clarity/manage-complex-conditions.md)
- [한 번에 한 가지만 처리하라](./do-one-thing.md)
- [가독성을 최우선으로 하라](../readability-first.md)
