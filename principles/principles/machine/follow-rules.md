# 규칙을 준수하라

## 정의

정한 규칙은 예외 없이 모두가 지킨다.

## 이유

- 일관성이 가독성의 기초
- 개인 취향으로 인한 불필요한 논쟁 방지
- 코드 리뷰 시 본질에 집중 가능
- 팀 전체의 예측 가능성 향상
- 자동화 도구의 효과적 활용

## 적용

### ✅ 좋은 예

```text
// Good: Consistent rule enforcement
team_rules {
    naming: "camelCase for variables"
    max_line_length: 80
    test_coverage: "minimum 80%"
}

// Everyone follows the same pattern
function calculateTotal(items) {
    const subtotal = items.reduce(sum)
    const tax = calculateTax(subtotal)
    return subtotal + tax
}
```

### ❌ 나쁜 예

```text
// Bad: Inconsistent rule application
function calc_total(items) {  // Breaking naming convention
    // "Just this once, I'll use snake_case"
    const sub_total = items.reduce(sum)
    const Tax = calculateTax(sub_total)  // Inconsistent casing
    return sub_total + Tax
}

// Undocumented "unspoken rule" about error handling
```

## 관련 원칙

- [글로벌 표준을 따르라](./follow-global-standards.md)
- [포매팅을 자동화하라](./automate-formatting.md)
- [규칙을 정의하라](../human/clarity/define-rules.md)
