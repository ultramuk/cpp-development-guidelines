# 예상 가능한 곳에 배치하라

## 정의

코드와 파일을 직관적이고 예측 가능한 위치에 배치하여 쉽게 찾을 수 있게 함.

## 이유

- 빠른 코드 탐색
- 학습 곡선 감소
- 팀 협업 효율성
- 구조 일관성 유지
- 인지 부하 감소

## 적용

### ✅ 좋은 예

```text
// Standard project structure
project/
  src/
    controllers/     // HTTP request handlers
    services/        // Business logic
    models/          // Data structures
    utils/           // Helper functions
    middleware/      // Request processing
    config/          // Configuration

// Predictable file naming
user.controller.ts   // Handles user routes
user.service.ts      // User business logic
user.model.ts        // User data model
user.test.ts         // User tests

// Colocated related files
components/
  Button/
    Button.tsx       // Component
    Button.test.tsx  // Tests
    Button.css       // Styles
    index.ts         // Export
```

### ❌ 나쁜 예

```text
// Confusing structure
src/
  misc/           // What goes here?
  stuff/          // Unclear purpose
  new/            // Temporary?
  old/            // Why keep this?
  todo/           // Mixed concerns

// Unpredictable locations
utils/
  UserComponent.js    // UI in utils?
models/
  formatDate.js       // Utility in models?
components/
  userService.js      // Service in components?

// Scattered related files
src/components/Button.js
tests/e2e/button.spec.js
assets/styles/btn.css
documentation/ui/button.md
config/button-config.json
```

## 관련 원칙

- [모듈명과 파일명을 일치시켜라](../clarity/match-module-filename.md)
- [일관된 용어를 사용하라](../clarity/use-consistent-terms.md)
- [규칙을 정의하라](../clarity/define-rules.md)
