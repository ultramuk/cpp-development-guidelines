# 라이프사이클을 명확히 하라

## 정의

프로그램이나 객체의 수명을 초기화-동작-종료 단계로 명확히 구분하고, 각
단계에서만 해당 작업 수행.

## 이유

- 리소스 관리 예측 가능
- 메모리 누수 방지
- 상태 변화 추적 용이
- 디버깅 단순화
- 시스템 안정성 향상

## 적용

### ✅ 좋은 예

```text
// Clear lifecycle phases
class ResourceManager:
    resources: List
    isInitialized: Boolean

    // Phase 1: Initialize - allocate all resources
    function initialize():
        resources = allocateResources(100)
        connections = createConnections(10)
        buffers = allocateBuffers(1024)

        if any allocation failed:
            cleanup()
            return false

        isInitialized = true
        return true

    // Phase 2: Operation - use resources without allocation
    function process(data):
        if not isInitialized:
            return error("Not initialized")

        // Use pre-allocated resources only
        buffer = getBuffer()
        result = transform(data, buffer)
        releaseBuffer(buffer)

        return result

    // Phase 3: Cleanup - release all resources
    function cleanup():
        for each resource in resources:
            release(resource)

        for each connection in connections:
            close(connection)

        isInitialized = false
```

### ❌ 나쁜 예

```text
// Mixed lifecycle - unclear phases
function processData():
    // Allocating during operation phase
    buffer = allocate(1024)

    result = compute(buffer)

    // Conditional cleanup - memory leak risk
    if result.isValid():
        free(buffer)
    // What if invalid? Memory leaked

    // Late initialization mixed with operation
    if database is null:
        database = createDatabase()

    // Creating resources mid-operation
    tempFile = createTempFile()
    // When is this cleaned up?
```

## 관련 원칙

- [가능한 정적 할당을 하라](./prefer-static-allocation.md)
- [생성자를 단순하게 유지하라](../simplicity/keep-constructors-simple.md)
- [에러를 즉시 처리하라](./handle-errors-immediately.md)
