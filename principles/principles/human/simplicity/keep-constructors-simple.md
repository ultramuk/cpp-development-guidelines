# 생성자를 단순하게 유지하라

## 정의

생성자는 객체 초기화만 담당, 복잡한 로직이나 부작용 배제.

## 이유

- 예측 가능한 객체 생성
- 테스트 용이성
- 디버깅 단순화
- 의존성 주입 가능
- 실패 처리 명확화

## 적용

### ✅ 좋은 예

```text
// Simple initialization only
class User {
    constructor(name, email) {
        this.name = name           // Simple assignment
        this.email = email         // Simple assignment
        this.createdAt = new Date() // Basic initialization
    }
}

// Dependency injection pattern
class OrderService {
    constructor(database, emailer) {
        this.database = database   // Store dependencies
        this.emailer = emailer     // No complex logic
    }

    // Complex setup in separate method
    async initialize() {
        await this.database.connect()
    }
}
```

### ❌ 나쁜 예

```text
// Constructor doing too much
class DataManager {
    constructor(config) {
        this.config = parseConfig(config)      // Parsing
        this.db = connectDatabase()            // I/O operation
        this.cache = initializeCache()         // Complex setup
        this.startSync()                       // Background process
        this.loadPlugins()                     // File operations
        // Constructor should not do all this!
    }
}

// Side effects in constructor
class FileLogger {
    constructor(filename) {
        this.file = openFile(filename)         // File I/O
        this.writeHeader()                     // Side effect
        globalLoggers.push(this)               // Global mutation
        // Unpredictable constructor behavior
    }
}
```

## 관련 원칙

- [한 번에 한 가지만 처리하라](./do-one-thing.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
- [실패를 명시적으로 처리하라](../robustness/handle-failures-explicitly.md)
