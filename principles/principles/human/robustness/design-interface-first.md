# 인터페이스를 먼저 설계하라

## 정의

구현보다 인터페이스(API, 계약)를 먼저 정의하여 명확한 경계와 책임 설정.

## 이유

- 명확한 계약 정의
- 병렬 개발 가능
- 테스트 작성 용이
- 변경 영향 최소화
- 의존성 역전 가능

## 적용

### ✅ 좋은 예

```text
// Define interface contract first
interface DataStore:
    function get(key: String) -> Value
    function put(key: String, value: Value) -> Boolean
    function delete(key: String) -> Boolean
    function exists(key: String) -> Boolean

// Use interface in business logic
class OrderService:
    store: DataStore

    function constructor(store: DataStore):
        this.store = store

    function saveOrder(order: Order):
        // Work with interface, not implementation
        return store.put(order.id, order)

// Implement interface later
class FileDataStore implements DataStore:
    function get(key: String) -> Value:
        // Specific file-based implementation
        return readFromFile(key)
```

### ❌ 나쁜 예

```text
// Implementation without interface
class DataHandler:
    // Adding methods as needed
    function saveData(data):
        // What format is data?
        // What does it return?

    function processStuff(input):
        // Vague contract
        // Parameters unclear
        // Return type unknown
```

## 관련 원칙

- [필요한 것만 노출하라](../maintainability/expose-only-necessary.md)
- [의존성을 명시적으로 선언하라](../maintainability/declare-dependencies-explicitly.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
