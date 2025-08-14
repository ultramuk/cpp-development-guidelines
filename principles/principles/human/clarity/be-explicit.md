# 명시적으로 표현하라

## 정의

숨겨진 동작보다 명확하고 직접적인 표현을 사용.

## 이유

- 추측과 가정으로 인한 오류 방지
- 코드 동작의 예측 가능성 향상
- 디버깅 시 명확한 추적 가능
- 새로운 팀원의 빠른 이해
- 의도하지 않은 부작용 방지

## 적용

### ✅ 좋은 예

```text
명시적 표현:
- 함수 반환값 명시
  return calculateTotal() > 0

- 타입 명시
  const count: number = 0

- 조건 명시
  if (user !== null && user.isActive === true)

- 범위 명시
  for (let i = 0; i < array.length; i++)

- 기본값 명시
  function greet(name = "Guest")
```

### ❌ 나쁜 예

```text
암시적 표현:
- 불명확한 반환
  return calculateTotal() // 무엇과 비교?

- 타입 추론 남용
  const result = getData() // 무슨 타입?

- 암시적 형변환 의존
  if (user) // null? undefined? false?

- 숨겨진 부작용
  updateUser() // 무엇이 변경되는지?

- 마법의 동작
  autoMagicProcess() // 무슨 일이?
```

## 관련 원칙

- [암시적 타입 변환을 피하라](../robustness/avoid-implicit-conversions.md)
- [의도를 드러내는 이름을 사용하라](./use-intention-revealing-names.md)
- [외부 의존성을 명확히 하라](../maintainability/clarify-external-dependencies.md)
