# 긍정문으로 작성하라

## 정의

조건문과 변수명은 부정보다 긍정 형태로 표현.

## 이유

- 인지 처리 속도 향상
- 논리 오류 가능성 감소
- 이중 부정 방지
- 코드 의도 명확화
- 디버깅 시 직관적 이해

## 적용

### ✅ 좋은 예

```pseudocode
// Use positive naming for flags and conditions
isEnabled = true           // not isDisabled
hasPermission = checkUser() // not noPermission
canExecute = validate()    // not cannotExecute
isVisible = show()         // not isHidden

// Structure conditions positively
if (isLoggedIn) {
    processUserRequest()   // handle logged in state
} else {
    redirectToLogin()      // handle not logged in
}

// Use positive flags
includeHeader = true
allowCache = true
enableLogging = true
```

### ❌ 나쁜 예

```pseudocode
// Negative naming creates confusion
isNotValid = false        // confusing double negative
disableCache = true       // negative action
noPermission = true       // negative state
isInvisible = false       // what does false mean here?

// Complex negative conditions are hard to read
if (!isNotEnabled) {      // double negative confusion
    doSomething()
}
if (!hasNoErrors) {       // triple negative thinking required
    handleError()
}

// Multiple negations are cognitive burden
if (!isDisabled == false) { // what state is this really?
    execute()
}
isNotInvalid = !isValid   // reader must decode multiple negations
```

## 관련 원칙

- [의도를 드러내는 이름을 사용하라](./use-intention-revealing-names.md)
- [명시적으로 표현하라](./be-explicit.md)
- [복잡한 조건을 명시적으로 관리하라](./manage-complex-conditions.md)
