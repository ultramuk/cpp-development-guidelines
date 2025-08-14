# 규칙을 정의하라

## 정의

팀 상황에 맞는 명확한 개발 규칙 수립.

## 이유

- 팀원 간 일관성 확보
- 의사결정 시간 단축
- 코드 리뷰 효율성 향상
- 온보딩 프로세스 개선
- 품질 기준 명확화

## 적용

### ✅ 좋은 예

```pseudocode
// Clear naming conventions documented and followed
// Variables: camelCase
userAccountBalance = 1000
isOrderComplete = false

// Constants: UPPER_SNAKE_CASE
MAX_RETRY_COUNT = 3
DEFAULT_TIMEOUT_SECONDS = 30

// Classes: PascalCase
class OrderProcessor {
    processOrder(order) { ... }
}

// Structural rules enforced
function calculateTotal(items) {    // max 20 lines per function
    // max 3 levels of indentation
    if (items.length > 0) {
        for (item in items) {
            if (item.isValid()) {
                total += item.price  // clear and simple
            }
        }
    }
    return total
}

// Process rules defined in documentation
// - Branch naming: feature/ticket-123-description
// - Commit format: "type: description"
// - Code review: minimum 2 approvals
```

### ❌ 나쁜 예

```pseudocode
// No consistent rules - chaos results
userBalance = 1000        // camelCase
user_age = 25            // snake_case
UserName = "john"        // PascalCase - inconsistent!

// "Just figure it out" approach
function doStuff(x, y, z, a, b, c, d, e, f) {  // too many parameters
    if (x) {                                   // no naming standards
        if (y) {
            if (z) {
                if (a) {
                    if (b) {               // too deep nesting
                        // buried logic
                    }
                }
            }
        }
    }
}

// Verbal-only rules that get forgotten
// "Try to keep functions small" - how small?
// "Use good variable names" - what's good?
// "Don't repeat yourself" - when is repetition okay?
```

## 관련 원칙

- [규칙을 준수하라](../../machine/follow-rules.md)
- [글로벌 표준을 따르라](../../machine/follow-global-standards.md)
- [일관된 용어를 사용하라](./use-consistent-terms.md)
