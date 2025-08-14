# 매직넘버를 사용하지 마라

## 정의

코드에 직접 작성된 숫자나 문자열 대신 의미 있는 이름의 상수 사용.

## 이유

- 의미 파악 용이
- 일괄 변경 가능
- 오류 감소
- 코드 의도 명확화
- 유지보수성 향상

## 적용

### ✅ 좋은 예

```text
명명된 상수:
const MAX_RETRY_COUNT = 3
const DEFAULT_TIMEOUT_MS = 5000
const TAX_RATE = 0.1
const HTTP_OK = 200

if (retries < MAX_RETRY_COUNT) {
    retry()
}

const totalPrice = price * (1 + TAX_RATE)

설정 객체:
const CONFIG = {
    maxUploadSize: 10 * 1024 * 1024, // 10MB
    sessionTimeout: 30 * 60 * 1000,   // 30분
    pageSize: 20
}
```

### ❌ 나쁜 예

```text
// Mysterious numbers
if (attempts < 3) {     // What does 3 mean?
    tryAgain()
}

if (response === 404) { // Why 404?
    showError()
}

setTimeout(save, 5000)  // 5000 what?

if (fileSize > 1048576) { // What's this number?
    reject('File too large')
}

// Hard-coded strings
if (userRole === 'admin') {  // Repeated everywhere
    allowAccess()
}

if (status === 'active') {   // String literals
    processUser()
}
```

## 관련 원칙

- [의도를 드러내는 이름을 사용하라](../clarity/use-intention-revealing-names.md)
- [코드로 설명하라](../clarity/explain-with-code.md)
- [일관된 용어를 사용하라](../clarity/use-consistent-terms.md)
