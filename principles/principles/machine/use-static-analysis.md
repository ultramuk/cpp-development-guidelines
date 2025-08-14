# 정적 검증을 활용하라

## 정의

실행 전에 발견할 수 있는 문제는 정적 분석 도구로 차단.

## 이유

- 런타임 전 오류 발견
- 잠재적 버그 사전 방지
- 코드 품질 자동 검증
- 보안 취약점 조기 발견
- 일관된 코드 품질 유지

## 적용

### ✅ 좋은 예

```text
// Good: Static analysis catches issues early
function processUser(user: User): string {
    // TypeScript ensures user is not null
    return user.name.toUpperCase()
}

// ESLint configuration
rules {
    "no-unused-vars": "error"
    "no-unreachable": "error"
    "complexity": ["error", 10]
}

// Caught at compile time, not runtime
```

### ❌ 나쁜 예

```text
// Bad: Runtime errors waiting to happen
function processUser(user) {
    // No type checking
    return user.name.toUpperCase()  // Crashes if user is null
}

// Ignoring warnings
// @ts-ignore
// eslint-disable-next-line
const data: any = fetchData()  // Bypassing all checks
```

## 관련 원칙

- [테스트로 동적 검증하라](./test-dynamically.md)
- [실패를 명시적으로 처리하라](../human/robustness/handle-failures-explicitly.md)
- [암시적 타입 변환을 피하라](../human/robustness/avoid-implicit-conversions.md)
