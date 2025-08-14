# 글로벌 표준을 따르라

## 정의

검증된 업계 표준과 가이드라인을 따른다.

## 이유

- 검증된 모범 사례 활용
- 새로운 팀원의 빠른 적응
- 커뮤니티 지원과 도구 활용 가능
- 개인 취향이 아닌 객관적 기준 확보
- 바퀴를 재발명하는 시간 낭비 방지

## 적용

### ✅ 좋은 예

```text
// Good: Following established standards
project_config {
    language: "JavaScript"
    style_guide: "Airbnb"
    linter: "ESLint with Airbnb config"
    api_design: "REST principles"
}

// Standard date format (ISO 8601)
function formatDate(date) {
    return date.toISOString()  // "2024-01-15T14:30:00Z"
}
```

### ❌ 나쁜 예

```text
// Bad: Custom conventions
team_rules {
    // Our special indentation: 3 spaces
    indent_size: 3
    // Our unique naming: snake_case for JS
    naming_convention: "snake_case"
}

// Non-standard date format
function format_date(date) {
    return date.month + "/" + date.day + "/" + date.year
}
```

## 관련 원칙

- [환경을 통일하라](./unify-environment.md)
- [규칙을 준수하라](./follow-rules.md)
- [포매팅을 자동화하라](./automate-formatting.md)
