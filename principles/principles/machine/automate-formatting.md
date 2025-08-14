# 포매팅을 자동화하라

## 정의

코드 스타일과 포매팅은 도구가 자동으로 처리.

## 이유

- 포매팅 논쟁에 시간 낭비 방지
- 일관된 코드 스타일 보장
- 코드 리뷰에서 본질에 집중
- 인간 실수 제거
- 팀 전체의 즉각적 통일성

## 적용

### ✅ 좋은 예

```text
// Good: Automated formatting
configure_formatter() {
    tool: "Prettier"
    on_save: true
    pre_commit_hook: enabled
    ci_validation: required
}

// Result: Consistent code style
if (condition) {
    doSomething()  // Automatically formatted
}
```

### ❌ 나쁜 예

```text
// Bad: Manual formatting
function process() {
  // Different indentation styles
    if(condition){
doSomething() // Inconsistent spacing
        }
}

// Code review comment: "Please fix indentation"
```

## 관련 원칙

- [글로벌 표준을 따르라](./follow-global-standards.md)
- [규칙을 준수하라](./follow-rules.md)
- [기계가 할 수 있는 일은 기계에게 맡겨라](./delegate-to-machines.md)
