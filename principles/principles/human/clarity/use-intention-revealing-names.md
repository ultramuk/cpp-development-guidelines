# 의도를 드러내는 이름을 사용하라

## 정의

변수, 함수, 클래스 등의 이름이 그 존재 이유와 역할을 명확히 드러냄.

## 이유

- 코드 이해 시간 대폭 단축
- 주석의 필요성 감소
- 잘못된 사용 방지
- 코드 리뷰 효율성 향상
- 디버깅 시 빠른 문제 파악

## 적용

### ✅ 좋은 예

```pseudocode
// Functions reveal their purpose clearly
function calculateTotalPrice(items, taxRate) {
    return items.sum() * (1 + taxRate)
}

// Variables reveal what they contain
isUserLoggedIn = checkLoginStatus()     // boolean state
maxRetryCount = 3                       // constant with unit
userAccountBalance = 1250.75            // amount in currency
delayInSeconds = 30                     // time with unit

// Classes reveal their responsibility
class EmailValidator {
    validate(email) { return isValidEmail(email) }
}
```

### ❌ 나쁜 예

```pseudocode
// Unclear names require guessing
function calc(x, y) {           // calculate what?
    return x * y
}

// Generic names reveal nothing
flag = true                     // what kind of flag?
temp = getData()               // temporary what?
data = process()               // what data? what processing?
obj = new Thing()              // what kind of object?

// Abbreviated names save characters but lose meaning
usr = getCurrentUsr()          // user?
val = getVal()                 // value of what?
ret = calc()                   // return what?
```

## 관련 원칙

- [코드로 설명하라](./explain-with-code.md)
- [일관된 용어를 사용하라](./use-consistent-terms.md)
- [모듈명과 파일명을 일치시켜라](./match-module-filename.md)
