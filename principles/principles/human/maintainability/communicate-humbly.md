# 겸손하게 소통하라

## 정의

코드 리뷰, 주석, 커밋 메시지에서 겸손하고 건설적인 태도 유지.

## 이유

- 팀 협업 향상
- 지식 공유 활성화
- 심리적 안전감 조성
- 학습 문화 구축
- 건설적 피드백 문화

## 적용

### ✅ 좋은 예

```text
// Constructive code review comments
"What do you think about using a map here for O(1) lookup?"
"If I understand correctly, this validates user input?"
"Have you considered extracting this into a helper function?"
"Nice approach! We could also consider caching the result."

// Clear explanations in code
function complexAlgorithm(data):
    // Using binary search here for performance
    // Time complexity: O(log n)
    // Note: data must be sorted

    // TODO: Consider adding parallel processing
    // Open to suggestions for optimization
```

### ❌ 나쁜 예

```text
// Unconstructive review comments
"This is wrong"
"Why would you do it this way?"
"This code is terrible"
"You clearly don't understand the pattern"

// Dismissive code comments
function badImplementation():
    // Previous dev was an idiot
    // Fixing this garbage code
    // No idea what they were thinking
```

## 관련 원칙

- [코드를 더 나은 상태로 남겨라](./leave-code-better.md)
- [지속적으로 개선하라](./improve-continuously.md)
- [규칙을 정의하라](../clarity/define-rules.md)
