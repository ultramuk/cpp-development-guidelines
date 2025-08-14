# 가능한 정적 할당을 하라

## 정의

동적 메모리 할당보다 정적 할당을 선호하여 예측 가능성과 안정성 확보.

## 이유

- 메모리 누수 방지
- 할당 실패 위험 제거
- 성능 예측 가능
- 메모리 단편화 방지
- 실시간 시스템 안정성

## 적용

### ✅ 좋은 예

```text
// Static allocation - predictable
const MAX_CONNECTIONS = 100
const BUFFER_SIZE = 4096

class Server:
    // Fixed-size arrays allocated once
    connections: Array[MAX_CONNECTIONS]
    buffers: Array[BUFFER_SIZE]

    function initialize():
        // Allocate everything upfront
        for i in 0 to MAX_CONNECTIONS:
            connections[i] = createConnection()

        // No allocation failures during operation
        return true

    function handleRequest(data):
        // Use pre-allocated resources
        buffer = getNextBuffer()
        connection = getAvailableConnection()

        // Process without allocation
        result = process(data, buffer)
        send(connection, result)

        // Return resources to pool
        releaseBuffer(buffer)
        releaseConnection(connection)
```

### ❌ 나쁜 예

```text
// Dynamic allocation - unpredictable
function processMessage(size):
    // Runtime allocation - can fail
    buffer = allocate(size)
    if buffer is null:
        return error("Out of memory")

    // Process data
    if hasError():
        return  // Memory leak!

    free(buffer)  // May not reach here

// Allocation in tight loop
function gameLoop():
    while running:
        // Allocating every frame
        particles = new Array()

        for i in 0 to particleCount:
            // Creating new objects constantly
            particles.add(new Particle())

        updateParticles(particles)
        // Garbage collection pressure
```

## 관련 원칙

- [불변성을 선호하라](./prefer-immutability.md)
- [에러를 즉시 처리하라](./handle-errors-immediately.md)
- [필요한 것만 만들어라](../simplicity/build-only-what-needed.md)
