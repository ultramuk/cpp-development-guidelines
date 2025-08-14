# 가독성을 최우선으로 하라

## 정의

모든 코드 작성 결정에서 가독성이 최우선.

## 이유

- 코드는 작성보다 읽는 횟수가 압도적으로 많음
- 이해하기 쉬운 코드가 수정하기도 쉬움
- 버그 발견과 디버깅 시간 단축
- 팀 전체의 생산성 향상
- 유지보수 비용 절감

## 적용

### ✅ 좋은 예

```text
// Good: Readability over cleverness
function calculateDiscountedPrice(originalPrice, discountPercentage) {
    const discountAmount = originalPrice * (discountPercentage / 100)
    const finalPrice = originalPrice - discountAmount
    return finalPrice
}

// Clear intent, easy to understand
if (user.isActive && user.hasValidSubscription) {
    grantAccess(user)
}
```

### ❌ 나쁜 예

```text
// Bad: Clever but unreadable
const p = (o, d) => o * (1 - d / 100)

// Compressed logic sacrificing clarity
return u.a && u.s ? g(u) : u.t ? r(u) : null

// Nested ternary operators for "efficiency"
const x = a ? b ? c : d : e ? f : g
```

## 관련 원칙

- [의도를 드러내는 이름을 사용하라](./clarity/use-intention-revealing-names.md)
- [코드로 설명하라](./clarity/explain-with-code.md)
- [명시적으로 표현하라](./clarity/be-explicit.md)
