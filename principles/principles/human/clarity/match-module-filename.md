# 모듈명과 파일명을 일치시켜라

## 정의

파일명과 파일 내 주요 모듈, 클래스, 함수명을 일치.

## 이유

- 파일 검색 시간 단축
- 모듈 위치 예측 가능
- 프로젝트 구조 파악 용이
- 임포트 경로 직관적
- 중복 방지

## 적용

### ✅ 좋은 예

```text
파일명과 내용 일치:
// File structure matches content
UserService.js → class UserService
user-validator.js → function validateUser()
config.json → configuration settings

// Clear directory structure
models/
  User.js → User model
  Product.js → Product model

services/
  EmailService.js → EmailService class
  PaymentService.js → PaymentService class
```

### ❌ 나쁜 예

```text
불일치하는 이름:
utils.js → class DatabaseManager
helpers.js → authentication functions
index.js → configuration constants
misc.js → UserService + ProductService + utilities

모호한 파일명:
functions.js
utilities.py
stuff.go
temp.java
new-file.cpp
```

## 관련 원칙

- [의도를 드러내는 이름을 사용하라](./use-intention-revealing-names.md)
- [일관된 용어를 사용하라](./use-consistent-terms.md)
- [파일당 하나의 컴포넌트만 작성하라](../simplicity/one-component-per-file.md)
