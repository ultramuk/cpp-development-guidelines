# 지속적으로 개선하라

## 정의

코드베이스를 지속적으로 리팩토링하고 개선하여 기술 부채 관리.

## 이유

- 기술 부채 축적 방지
- 코드 품질 유지
- 개발 속도 유지
- 버그 발생 감소
- 팀 사기 향상

## 적용

### ✅ 좋은 예

```text
// Incremental improvements
function processData(input):
    // TODO: Replace with efficient algorithm next sprint
    // FIXME: Add input validation
    // REFACTOR: Extract magic numbers to constants

    result = slowAlgorithm(input)  // Temporary solution
    return result

// Track and measure improvements
// Before: O(n²) complexity, 500ms average
// After: O(n log n) complexity, 50ms average
function optimizedSort(data):
    // Replaced bubble sort with merge sort
    // 10x performance improvement
    return mergeSort(data)

// Regular refactoring schedule
// Week 1: Address TODO items
// Week 2: Improve test coverage
// Week 3: Optimize bottlenecks
// Week 4: Clean up technical debt
```

### ❌ 나쁜 예

```text
// Accumulated technical debt
function legacyProcessor():
    // TODO: Fix this hack (added 2019)
    // Still using deprecated API
    // Temporary workaround became permanent

    try:
        // Multiple nested try-catch blocks
        try:
            // Hardcoded values everywhere
            timeout = 5000  // Should be configurable
            retries = 3     // Magic number

            // Copy-pasted code from 5 other places
            // Never refactored
        catch:
            // Ignore all errors
    catch:
        // More error suppression

// Avoiding improvements
// "If it works, don't touch it"
// "We'll rewrite it someday"
// "No time for refactoring"
```

## 관련 원칙

- [코드를 더 나은 상태로 남겨라](./leave-code-better.md)
- [필요한 것만 최적화하라](../simplicity/optimize-only-what-needed.md)
- [테스트로 동적 검증하라](../../machine/test-dynamically.md)
