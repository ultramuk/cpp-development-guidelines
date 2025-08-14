# 테스트로 동적 검증하라

## 정의

실제 동작은 자동화된 테스트로 검증.

## 이유

- 디버깅보다 체계적인 문제 발견
- 회귀 버그 방지
- 코드 변경의 안전성 보장
- 명세서 역할 수행
- 리팩토링 시 신뢰성 확보

## 적용

### ✅ 좋은 예

```text
// Good: Automated testing
test("calculateDiscount applies correct percentage") {
    // Arrange
    const price = 100
    const discount = 0.2

    // Act
    const result = calculateDiscount(price, discount)

    // Assert
    expect(result).toBe(80)
}

// Automated in CI/CD pipeline
pipeline {
    on_commit: run_all_tests()
    on_fail: block_merge()
}
```

### ❌ 나쁜 예

```text
// Bad: Manual verification
function calculateDiscount(price, discount) {
    result = price * (1 - discount)
    console.log(result)  // "I'll check the output manually"
    return result
}

// No tests written
// "I tested it myself, it works"
```

## 관련 원칙

- [정적 검증을 활용하라](./use-static-analysis.md)
- [기계가 할 수 있는 일은 기계에게 맡겨라](./delegate-to-machines.md)
- [실패를 명시적으로 처리하라](../human/robustness/handle-failures-explicitly.md)
