# C++ 명명 및 포맷팅 규칙

Version v1.0.0 Created 2025-06-30 Owner @movingChurch

---

> **설명**: 코드 포맷팅은 `clang-format`을 통해 자동으로 검증됩니다. 모든 코드는
> 프로젝트에서 정의된 포맷팅 규칙을 따라야 합니다. **포매터의 결과는 항상 인간의
> 판단보다 우선합니다.**
>
> **설정**: 포맷팅 설정은 `assets/.clang-format` 파일에 정의되어 있습니다. 다음
> 규칙들은 해당 설정의 주요 내용을 설명합니다.

---

## 1. 목차

1. [명명 규칙](#2-명명-규칙)
2. [포맷팅 규칙](#3-포맷팅-규칙)

---

## 2. 명명 규칙

### 2.1 요약 표

| 코드 요소                       | 명명 스타일            | 예시                                       |
| ------------------------------- | ---------------------- | ------------------------------------------ |
| `file`                          | `snake_case`           | `feature_detector.cpp`                     |
| `type`                          | `PascalCase`           | `class FeatureDetector;`                   |
| `variable::basic`               | `snake_case`           | `uint32_t feature_size;`                   |
| `variable::class_member`        | `snake_case_`          | `uint32_t feature_size_;`                  |
| `variable::struct_member`       | `snake_case`           | `double point_x;`                          |
| `constant`                      | `PascalCase`           | `const auto OriginX{0.0};`                 |
| `global/member/static constant` | `kPascalCase`          | `constexpr int kMaxConnections = 10;`      |
| `function`                      | `PascalCase`           | `double Multiply(double lhs, double rhs);` |
| `method`                        | `PascalCase`           | `int64_t GetCurrentTime();`                |
| `namespace`                     | `snake_case`           | `namespace sensor::lidar { ... }`          |
| `enumerator`                    | `kPascalCase`          | `enum class TimeScale { kNano, kMilli };`  |
| `macro`                         | `SCREAMING_SNAKE_CASE` | `#define MAX_BUFFER_SIZE 1024`             |

### 2.2 명명 규칙

#### 명명 규칙 1: 수동적 객체(존재)는 명사로, 능동적 객체는 '동사+er'로, 행동(행위)은 명령문으로 명명

- **적용 범위**: 모든 식별자
- **근거**: 역할에 따른 통일된 명명 규칙은 코드의 의도를 명확하게 전달합니다.

```cpp
// GOOD: Being (수동적 객체)
struct Point2D {
  double x;
  double y;
};

// GOOD: Being (능동적 객체)
class FeatureDetector {
  Feature DetectFeature();
};

// GOOD: Doing (행위)
double Multiply(double lhs, double rhs);
```

### 명명 규칙 2: 클래스 멤버 변수에는 후행 밑줄 `_`을 사용

- **적용 범위**: 클래스 멤버 변수
- **근거**: 멤버 변수를 명확히 구분하여 가독성을 향상시킵니다.

```cpp
// GOOD
class FeatureDetector {
private:
  uint16_t feature_size_;
};

// BAD
class FeatureDetector {
private:
  uint16_t m_feature_size; // 헝가리안 표기법은 사용하지 않습니다.
};
```

### 명명 규칙 3: 상수에는 지정된 접두사와 대소문자 규칙을 사용

- **적용 범위**: `constexpr` 또는 `const` 변수
- **근거**: 상수를 가변 변수와 명확히 구분하여 가독성을 향상시키고 실수로 인한
  수정을 방지합니다. 전역/멤버/정적 상수의 `k` 접두사는 범위를 명확하게
  나타냅니다.

```cpp
// GOOD

// 전역 상수와 정적 멤버 상수는 kPascalCase를 사용합니다.
constexpr int kMaxConnections = 10;

class MyClass {
 public:
  static constexpr int kDefaultTimeoutMs = 5000;

  explicit MyClass(int max_retries) : kMaxRetries(max_retries) {}

 private:
  // 멤버 상수는 kPascalCase를 사용합니다.
  const int kMaxRetries;
};

void DoSomething() {
  // 지역 상수는 'k' 접두사 없이 PascalCase를 사용합니다.
  const auto OriginX{0.0};
  const int MaxIterations = 100;
}
```

---

## 3. 포맷팅 규칙

### 포맷 규칙 1: 라인 길이는 80자를 초과하지 않아야 함

- **적용 범위**: 모든 소스 파일
- **근거**: 코드 가독성을 향상시키고 코드가 한 화면에 맞도록 하여 이해하기 쉽게
  만듭니다.

### 포맷 규칙 2: 들여쓰기는 2개의 공백을 사용하고 문자를 UTF-8로 인코딩

- **적용 범위**: 모든 소스 파일
- **근거**: 편집기 간의 불일치를 방지하고 문자 인코딩 문제를 피합니다. 탭 대신
  공백을 사용하며, 1개의 들여쓰기는 2개의 공백과 같습니다.

### 포맷 규칙 3: 함수 선언 및 정의 형식을 준수

- **적용 범위**: 모든 함수 선언 및 정의
- **근거**: 일관된 형식은 코드 가독성을 향상시킵니다.
- **규칙**:
  - 반환 타입은 함수 이름과 같은 줄에 위치합니다.
  - 함수 이름과 여는 괄호 `(` 사이에 공백을 두지 않습니다.
  - 괄호와 매개변수 사이에 공백을 두지 않습니다.
  - 여는 중괄호 `{`는 항상 선언 줄의 끝에 위치하며, 닫는 괄호 `)` 뒤에 한 칸의
    공백을 둡니다.
  - 닫는 중괄호 `}`는 별도의 줄에 위치하거나 (짧은 함수의 경우) 여는 중괄호와
    같은 줄에 위치합니다.
  - 한 줄에 작성할 수 있다면 불필요한 줄 바꿈을 사용하지 않습니다.
  - 한 줄에 맞지 않는 경우, 여는 괄호 `(` 다음에서 줄을 바꾸고 4개의 공백(2개의
    들여쓰기)으로 들여쓰기 합니다.
  - 각 인수는 새 줄에 위치하며, 닫는 괄호 `)`는 마지막 인수 다음의 새 줄에
    정렬됩니다.

```cpp
// GOOD: 일반적인 함수 정의
ReturnType ClassName::FunctionName(Type par_name1, Type par_name2) {
  DoSomething();
  ...
}

// GOOD: 한 줄에 맞지 않는 함수 정의
ReturnType ClassName::ReallyLongFunctionName(
    Type par_name1,  // 2개의 들여쓰기 (4개의 공백)
    Type par_name2,
    Type par_name3) {
  DoSomething();
  ...
}

// GOOD: 속성 사용 시
ABSL_ATTRIBUTE_NOINLINE void ExpensiveFunction();
[[nodiscard]] bool IsOk();
```

### 포맷 규칙 4: 람다 표현식 형식을 준수

- **적용 범위**: 모든 람다 표현식
- **근거**: 일관된 람다 형식은 코드 가독성을 향상시킵니다.
- **규칙**:
  - 참조 캡처에서 `&`와 변수 이름 사이에 공백을 두지 않습니다.
  - 짧은 람다는 함수 인수로 인라인 사용할 수 있습니다.

```cpp
// GOOD: 기본 람다
int32_t x{0};
auto x_plus_n = [&x](int32_t n) -> int32_t { return x + n; }

// GOOD: 인라인 람다
absl::flat_hash_set<int> to_remove = {7, 8, 9};
std::vector<int> digits = {3, 9, 1, 8, 4, 7, 1};
digits.erase(std::remove_if(digits.begin(), digits.end(), [&to_remove](int32_t i) {
               return to_remove.contains(i);
             }),
             digits.end());
```

### 포맷 규칙 5: 함수 호출 형식을 준수

- **적용 범위**: 모든 함수 호출
- **근거**: 일관된 호출 형식은 코드 명확성을 향상시킵니다.
- **규칙**:
  - 맞는다면 한 줄에 작성합니다.
  - 한 줄에 맞지 않는 경우, 인수를 다음 줄로 이동하고 첫 번째 인수와 정렬합니다.
  - 함수 시그니처가 너무 긴 경우, 첫 번째 인수 다음에서 줄을 바꾸고 4개의
    공백(2개의 들여쓰기)으로 들여쓰기 합니다.

```cpp
// GOOD: 한 줄 호출
bool result = DoSomething(argument1, argument2, argument3);

// GOOD: 인수 줄 바꿈
bool result = DoSomething(very_very_very_very_long_argument1,
                          argument2, argument3);

// GOOD: 모든 인수를 새 줄에
if (...) {
    bool result = DoSomething(
        argument1, argument2,  // 2개의 들여쓰기 (4개의 공백)
        argument3, argument4);
}
```

### 포맷 규칙 6: 반복문과 조건문에는 항상 중괄호 `{}`를 사용하고 지정된 형식을 따름

- **적용 범위**: `if`, `else`, `for`, `while`, `switch` 문
- **근거**: 논리적 오류를 방지하고 코드 명확성을 향상시킵니다.
- **규칙**:
  - `if`, `else`, `for`, `while`과 같은 키워드와 여는 괄호 `(` 사이에 한 칸의
    공백을 둡니다.
  - 괄호와 조건 사이에 공백을 두지 않습니다.
  - 닫는 괄호 `)`와 여는 중괄호 `{` 사이에 한 칸의 공백을 둡니다.
  - 한 줄 조건문이나 반복문이라도 항상 중괄호 `{}`를 사용합니다.
  - 빈 본문을 가진 반복문의 경우 `continue;` 또는 빈 중괄호 `{}`를 사용합니다.

```cpp
// GOOD
if (condition) {
  DoOneThing();
  DoAnotherThing();
} else if (int a = f(); a != 3) {
  DoAThirdThing(a);
} else {
  DoNothing();
}

for (int i = 0; i < 10; ++i) {
  RepeatAThing();
}

for (auto x : collection) {
  ...
}

while (condition) {
  continue;
}

// BAD
if(condition) {}                  // Bad: 'if' 뒤에 공백 없음
if ( condition ) {}               // Bad: 괄호와 조건 사이에 공백
if (condition){}                  // Bad: ')'와 '{' 사이에 공백 없음
if (condition) DoSomething();     // Bad: 중괄호 없음
```

### 포맷 규칙 7: 포인터와 참조 표현식의 공백 규칙을 준수

- **적용 범위**: 포인터/참조 변수 선언 및 사용
- **근거**: 일관된 스타일은 가독성을 향상시킵니다.
- **규칙**:
  - `*` 또는 `&`를 변수 이름이 아닌 타입 옆에 배치하고, 사이에 공백을 두지
    않습니다 (`int* x`, `int& x`).
  - 포인터 연산자 `->`와 `.` 주위에 공백을 두지 않습니다.

```cpp
// GOOD
float& example_variable;
const auto* data = *example_class->get_status().data;

// BAD
float &example_variable;
const auto * data = *example_class -> get_status() . data;
```

### 포맷 규칙 8: 생성자 초기화 리스트의 지정된 형식을 따름

- **적용 범위**: 클래스 생성자
- **근거**: 가독성을 향상시키고 일관성을 유지합니다.
- **규칙**:
  - 짧은 초기화 리스트는 한 줄에 작성할 수 있습니다.
  - 긴 초기화 리스트의 경우, 콜론 `:` 다음에서 줄을 바꾸고 4개의 공백(2개의
    들여쓰기)으로 들여쓰기 합니다.
  - 각 멤버 초기화를 새 줄에 작성합니다.

```cpp
// GOOD: 긴 초기화 리스트의 경우
MyClass::MyClass(int var)
    : some_var_(var),
      some_other_var_(var + 1) {
  DoSomething();
}

// GOOD: 한 줄에 맞는 경우
MyClass::MyClass(int var) : some_var_(var) {}
```
