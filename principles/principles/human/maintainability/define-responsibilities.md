# 모든 것에 책임과 역할을 정의하라

## 정의

모든 모듈, 클래스, 함수는 명확하고 단일한 책임을 가지며, 그 경계를 명확히 함.

## 이유

- 변경 영향 범위 제한
- 코드 위치 예측 가능
- 테스트 단위 명확화
- 재사용성 향상
- 유지보수 용이성

## 적용

### ✅ 좋은 예

```text
// Single responsibility - each class has one clear purpose
class FileReader:
    // Only responsible for reading files
    function read(path: String) -> String:
        file = openFile(path)
        content = file.readAll()
        file.close()
        return content

class DataValidator:
    // Only responsible for validation
    function validate(data: Object) -> Boolean:
        if data.name is empty:
            return false
        if data.age < 0:
            return false
        return true

class EmailSender:
    // Only responsible for sending emails
    function send(to: String, subject: String, body: String):
        message = createMessage(to, subject, body)
        smtpClient.send(message)
```

### ❌ 나쁜 예

```text
// Mixed responsibilities - violates single responsibility
class UserManager:
    // Too many unrelated responsibilities
    function loadUserFromDatabase(id):
        // Database access

    function validateUserInput(data):
        // Validation logic

    function sendWelcomeEmail(user):
        // Email functionality

    function generateReport(users):
        // Report generation

    function updateUserInterface():
        // UI updates

    function calculateUserScore(user):
        // Business logic

    function cacheUserData(user):
        // Caching logic
```

## 관련 원칙

- [한 번에 한 가지만 처리하라](../simplicity/do-one-thing.md)
- [필요한 것만 노출하라](./expose-only-necessary.md)
- [인터페이스를 먼저 설계하라](../robustness/design-interface-first.md)
