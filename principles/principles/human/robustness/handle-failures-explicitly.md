# 실패를 명시적으로 처리하라

## 정의

모든 실패 가능성을 예상하고, 각 경우에 대한 명확한 처리 방법 구현.

## 이유

- 시스템 안정성 향상
- 디버깅 시간 단축
- 사용자 경험 개선
- 데이터 무결성 보장
- 예측 가능한 동작

## 적용

### ✅ 좋은 예

```text
// Explicit failure handling
function saveDocument(document):
    // Check preconditions
    if document is null:
        return error("Document cannot be null")

    if not document.isValid():
        return error("Document validation failed")

    // Try to save with explicit error cases
    result = database.save(document)

    if result is NetworkError:
        log("Network failure during save")
        return error("Unable to reach database")

    if result is DiskFullError:
        log("Disk space exhausted")
        notifyAdmin("Disk full on database server")
        return error("Storage full")

    if result is Success:
        log("Document saved: " + document.id)
        return success(document.id)

    // Unexpected error - still handle it
    return error("Unknown save error: " + result)
```

### ❌ 나쁜 예

```text
// Ignored failures - dangerous
function updateUserProfile(userId, data):
    // No null check
    user = getUser(userId)
    user.name = data.name  // What if user is null?

    // No validation
    user.age = data.age  // What if age is negative?

    // Silent failure
    try:
        saveUser(user)
    catch:
        // Error swallowed - user thinks it saved

    return "Success"  // Lies to caller
```

## 관련 원칙

- [에러를 즉시 처리하라](./handle-errors-immediately.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
- [인터페이스를 먼저 설계하라](./design-interface-first.md)
