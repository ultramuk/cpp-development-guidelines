# 필요한 것만 최적화하라

## 정의

실제 성능 문제가 확인된 부분만 최적화, 추측 기반 조기 최적화 금지.

## 이유

- 가독성 유지
- 개발 시간 효율성
- 유지보수성 보존
- 실제 병목 해결
- 복잡도 최소화

## 적용

### ✅ 좋은 예

```text
// Initial: Clear, readable code
function processData(items):
    result = []
    for each item in items:
        if item.isValid():
            result.add(transform(item))
    return result

// After profiling shows this is a bottleneck
// Optimize only this critical path
function processDataOptimized(items):
    // Pre-allocate for performance
    result = allocateArray(items.length)
    index = 0

    // Process in batches for cache efficiency
    for each batch in getBatches(items, 100):
        for each item in batch:
            if item.isValid():
                result[index] = transform(item)
                index++

    return result.slice(0, index)
```

### ❌ 나쁜 예

```text
// Premature optimization without measurement
class Point:
    // Manually inlining everything "for speed"
    x: number
    y: number

    // Unrolled loop "for performance"
    function distance(other):
        dx0 = this.x - other.x
        dy0 = this.y - other.y
        return sqrt(dx0*dx0 + dy0*dy0)

// Over-optimized simple logic
function findItem(list, target):
    // Complex binary search for 10 items
    // Hash map for tiny dataset
    // Caching for rarely called function

    // Instead of simple:
    // for item in list:
    //     if item.id == target:
    //         return item

// Sacrificing readability
// One-liner that's impossible to understand
result = [x for x in (y[2] if len(y)>2 and y[1] else z) if x and (lambda a:a>0)(x)]
```

## 관련 원칙

- [필요한 것만 만들어라](./build-only-what-needed.md)
- [가독성을 최우선으로 하라](../readability-first.md)
- [명시적으로 표현하라](../clarity/be-explicit.md)
