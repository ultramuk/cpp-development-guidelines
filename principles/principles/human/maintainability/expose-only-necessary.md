# 필요한 것만 노출하라

## 정의

모듈이나 클래스의 인터페이스는 최소한으로 유지하고, 내부 구현은 숨김.

## 이유

- 캡슐화 강화
- 의존성 최소화
- 변경 자유도 확보
- API 단순화
- 오용 방지

## 적용

### ✅ 좋은 예

```text
// Minimal public interface
class PaymentProcessor:
    // Only expose what clients need
    function processPayment(amount: Number, cardNumber: String) -> Boolean:
        if not validateCard(cardNumber):
            return false

        token = tokenizeCard(cardNumber)
        result = chargeCard(token, amount)
        return result.success

    // Keep implementation details private
    private function validateCard(number: String) -> Boolean:
        // Internal validation logic

    private function tokenizeCard(number: String) -> Token:
        // Security implementation

    private function chargeCard(token: Token, amount: Number) -> Result:
        // Payment gateway integration
```

### ❌ 나쁜 예

```text
// Over-exposure - everything is public
class DatabaseConnection:
    // All internals exposed
    connectionString: String
    password: String  // Security risk!
    connectionPool: Array
    internalCache: Map
    debugMode: Boolean
    tempBuffer: Buffer

    connect(): void
    disconnect(): void
    executeRawSQL(): void  // Dangerous!
    dropAllTables(): void  // Why is this public?
    getInternalState(): Object
    resetEverything(): void
```

## 관련 원칙

- [인터페이스를 먼저 설계하라](../robustness/design-interface-first.md)
- [모든 것에 책임과 역할을 정의하라](./define-responsibilities.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
