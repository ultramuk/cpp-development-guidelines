# 의존성을 명시적으로 선언하라

## 정의

모든 의존성을 명확하게 선언하고, 암시적이거나 숨겨진 의존성 회피.

## 이유

- 의존성 추적 가능
- 테스트 용이성
- 모듈 독립성 확보
- 순환 의존 방지
- 코드 이해도 향상

## 적용

### ✅ 좋은 예

```text
// Constructor injection
class OrderService {
    constructor(database, emailService, logger) {
        this.database = database       // All dependencies explicit
        this.emailService = emailService
        this.logger = logger
    }

    processOrder(order) {
        this.logger.info('Processing order')
        // Dependencies clearly visible
    }
}

// Explicit imports
import { validateUser } from './validators'
import { EmailService } from './email'
import { DatabaseClient } from './database'

// Parameter passing
function calculateTotal(items, taxRate, discountRate) {
    // All dependencies as parameters
    return items.reduce((sum, item) => sum + item.price, 0) * taxRate
}
```

### ❌ 나쁜 예

```text
// Hidden dependencies
class UserService {
    updateUser(user) {
        // Where do these come from?
        const config = globalConfig          // Global variable
        const db = DatabaseSingleton.get()  // Singleton
        const logger = getCurrentLogger()   // Static method
        // Dependencies not visible in signature
    }
}

// Service locator anti-pattern
class PaymentProcessor {
    process(payment) {
        // Runtime dependency lookup
        const gateway = ServiceLocator.find('PaymentGateway')
        const validator = ServiceLocator.find('Validator')
        // Hard to test, unclear dependencies
    }
}

// Global state dependency
function calculateTax(amount) {
    return amount * window.TAX_RATE  // Hidden global dependency
}
```

## 관련 원칙

- [전역변수를 사용하지 마라](../simplicity/avoid-global-variables.md)
- [외부 의존성을 명확히 하라](./clarify-external-dependencies.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
