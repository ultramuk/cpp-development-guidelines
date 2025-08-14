# 암시적 타입 변환을 피하라

## 정의

타입 변환은 명시적으로 수행, 언어의 자동 변환에 의존 금지.

## 이유

- 예측 가능한 동작
- 버그 조기 발견
- 의도 명확화
- 타입 안정성
- 디버깅 용이성

## 적용

### ✅ 좋은 예

```text
// Explicit type conversion
function processUserInput(input):
    // Convert number to string explicitly
    ageText = toString(age)

    // Convert string to number with validation
    if isNumeric(input):
        value = toNumber(input)
    else:
        return error("Input must be numeric")

    // Explicit null check
    if data is not null:
        process(data)
```

### ❌ 나쁜 예

```text
// Implicit conversion - unclear intent
function calculateTotal(price, quantity):
    // Mixing string and number without conversion
    total = price + quantity  // "10" + 5 = "105" or 15?

    // Truthy/falsy check - what about empty string?
    if userInput:
        process(userInput)

    // Unclear comparison
    if value == null:  // null or undefined?
        handleEmpty()
```

## 관련 원칙

- [명시적으로 표현하라](../clarity/be-explicit.md)
- [의도를 드러내는 이름을 사용하라](../clarity/use-intention-revealing-names.md)
- [실패를 명시적으로 처리하라](./handle-failures-explicitly.md)
