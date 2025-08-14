# 파일당 하나의 컴포넌트만 작성하라

## 정의

각 파일은 하나의 클래스, 컴포넌트, 또는 주요 기능만 포함.

## 이유

- 파일 찾기 쉬움
- 버전 관리 충돌 감소
- 테스트 파일 매핑 명확
- 코드 네비게이션 향상
- 의존성 관리 단순화

## 적용

### ✅ 좋은 예

```text
// File: UserProfile.file
class UserProfile:
    name: string
    email: string

    function display():
        // Only UserProfile logic

// File: WindowManager.file
class WindowManager:
    windows: list

    function create():
        // Only WindowManager logic

// Clean file structure
project/
  components/
    UserProfile.file
    UserList.file
    UserDetail.file
```

### ❌ 나쁜 예

```text
// File: graphics.file - Multiple components in one file
class Renderer:
    // Rendering logic

class Shader:
    // Shader logic

class Texture:
    // Texture logic

class Material:
    // Material logic

// File: utils.file - Mixed responsibilities
class DatabaseManager:
    // Database operations

class EmailSender:
    // Email logic

function formatDate():
    // Date formatting

function validateInput():
    // Validation logic
```

## 관련 원칙

- [모듈명과 파일명을 일치시켜라](../clarity/match-module-filename.md)
- [한 번에 한 가지만 처리하라](./do-one-thing.md)
- [모든 것에 책임과 역할을 정의하라](../maintainability/define-responsibilities.md)
