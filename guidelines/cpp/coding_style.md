# C++ 코딩 스타일 규칙

Version v1.0.0 Created 2025-06-30

Owner @movingChurch

---

## 0. 개요

- **목적**: 코딩 관례를 표준화하고 불필요한 논쟁을 줄여 코드 가독성, 성능, 개발
  생산성을 향상시킵니다.
- **범위**: C++20 표준을 따르며 Google C++ Style Guide를 기반으로 합니다.
- **대상**: 이 코딩 스타일 가이드를 따르는 모든 C++ 개발자입니다.

---

## 1. 목차

1. [핵심 원칙](#2-핵심-원칙)
2. [포맷](#3-포맷)
3. [스타일 규칙](#4-스타일-규칙)
4. [모범 사례](#5-모범-사례)

---

## 2. 핵심 원칙

자세한 개발 원칙은
[C++ 개발 원칙](../../principles/core-philosophy/principles.md) 문서를
참조하세요.

---

## 3. 포맷

> **설명**: 코드 포매팅은 `clang-format`을 통해 자동으로 검증됩니다. 모든 코드는
> 프로젝트에서 정의한 포매팅 규칙을 따라야 합니다. **포매터의 결과가 항상 인간의
> 판단보다 우선됩니다.**
>
> **구성**: 포매팅 설정은 `assets/.clang-format` 파일에 정의되어 있습니다. 다음
> 규칙들은 이 구성의 주요 측면들을 설명합니다.

자세한 네이밍 및 포매팅 규칙은 [C++ 네이밍 및 포매팅 규칙](./formatting.md)
문서를 참조하세요.

---

## 4. 스타일 규칙

> **설명**: 이 섹션의 스타일 규칙들은 `clang-tidy`를 사용하여 검사할 수
> 있습니다. 일부 규칙은 자동으로 수정 가능하지만, 대부분은 개발자의 신중한
> 검토가 필요합니다.
>
> **구성**: `clang-tidy` 설정은 `assets/.clang-tidy` 파일에 정의되어 있습니다.

### 4.1 헤더 파일

설명: 모든 소스 파일(`.cpp`)은 해당하는 헤더 파일(`.hpp`)을 가져야 하며, 다음의
경우는 예외입니다:

- `main()`을 포함하는 실행 파일용 소스 파일
- 테스트용 소스 파일

#### 헤더 규칙 1: 자체 완결적 헤더

- 모든 헤더 파일은 단독으로 컴파일 가능해야 합니다.
- 포함을 위한 비헤더 파일은 `.inc` 확장자를 가져야 합니다.
- 인라인과 템플릿의 경우, 선언과 정의는 같은 헤더 파일에 있어야 하며, 다른 헤더
  파일로 분리하지 마세요.

**구현:**

- `#define` 가드를 사용하세요.
- 필요한 모든 참조를 직접 포함하고 다른 헤더에 포함된 헤더에 의존하지 마세요.
- 헤더 파일 간의 의존성을 최대한 최소화하세요.

#### 헤더 규칙 2: #define 가드

- 모든 헤더 파일(`.h`, `.hpp`)은 다중 포함을 방지하기 위해 `#define` 가드를
  가져야 합니다.
- 하지만 C++20 모듈 인터페이스 파일(`.ixx`, `.cppm` 등)은 헤더 가드를 사용하지
  않습니다.
  - 유일성을 보장하기 위해 `#define` 가드는 프로젝트 소스 트리의 절대 경로를
    기반으로 해야 합니다.
  - `<PROJECT_NAME>__<PATH>__<FILE_NAME>_HPP_` 형식을 가져야 합니다.

```cpp
// include/vision/feature/surf.hpp
#ifndef VISION__FEATURE__SURF_HPP_
#define VISION__FEATURE__SURF_HPP_

// ...

#endif  // VISION__FEATURE__SURF_HPP_
```

#### 헤더 규칙 3: 사용하는 것을 포함하세요

- 파일에서 사용되는 모든 심볼의 헤더가 포함되어야 합니다.
  - 특히 `std library`의 헤더는 사용되는 곳에 포함되어야 합니다.
  - 소스나 헤더 파일이 다른 곳에서 정의된 심볼을 참조한다면, 해당 파일은 그
    심볼의 선언이나 정의를 제공하는 적절한 헤더 파일을 직접 포함해야 합니다.
  - 간접적인 포함에 의존하지 마세요.

```cpp
// function.hpp
#ifndef FUNCTION_HPP_
#define FUNCTION_HPP_

#include <string>

// ...

#endif // FUNCTION_HPP_


// example.hpp
#ifndef EXAMPLE_HPP_
#define EXAMPLE_HPP_

#include <string>  // std::string의 헤더, example.hpp에 포함되어야 함
#include "function.hpp"

std::string getFileNameString();

#endif // EXAMPLE_HPP_
```

#### 헤더 규칙 4: 전방 선언

- 전방 선언은 헤더 파일 간의 불필요한 `#include`를 줄여 컴파일 시간을 단축하는
  데 유용합니다.
- 특히 다음과 같은 경우에 신중하게 사용하는 것이 권장됩니다:
  - 두 클래스가 서로를 참조하는 순환 의존성을 해결하기 위해
  - 특정 클래스의 포인터나 참조만 필요할 때, 전체 클래스 정의 포함을 피하기 위해
  - Pimpl Idiom을 사용할 때
- 하지만 단순히 `#include`를 피하기 위해 남용하지 마세요. 전방 선언된 타입의
  크기나 멤버에 접근해야 할 때는 완전한 타입 정의가 필요함을 알아두세요.

```cpp
// GOOD: my_class.hpp
#ifndef MY_CLASS_HPP_
#define MY_CLASS_HPP_

class OtherClass;  // 전방 선언

class MyClass {
 public:
  void DoSomething(OtherClass* other);
 private:
  OtherClass* other_ptr_;
};

#endif // MY_CLASS_HPP_
```

#### 헤더 규칙 5: 인라인 함수

- **함수를 인라인으로 정의하는 것은 10줄 이하와 같이 작을 때만 해야 합니다.**
- **10줄을 초과하는 함수는 인라인으로 정의하지 마세요.**
- **루프나 switch 문을 포함하는 함수에는 inline을 사용하지 마세요.**
- 함수를 `inline`으로 선언하는 것이 인라인화를 보장하지는 않습니다. 재귀 함수나
  가상 함수는 인라인되지 않습니다.

```cpp
// GOOD: 10줄 이하의 작은 함수
inline int Add(int a, int b) {
  return a + b;
}

// BAD: 10줄을 초과하거나 복잡한 제어 흐름을 가진 함수
inline void ComplexFunction(int n) {
  if (n < 0) {
    // ...
  }
  for (int i = 0; i < n; ++i) {
    // ...
  }
}
```

#### 헤더 규칙 6: Include의 이름과 순서

- 헤더를 다음 순서로 포함하며, 각 그룹 사이에는 빈 줄 하나를 넣습니다:
  - 관련 헤더 (소스 파일의 경우)
  - C 시스템 헤더
  - C++ 표준 라이브러리 헤더
  - 기타 라이브러리 헤더 (3rd party)
  - 프로젝트의 헤더
- include 경로에 `.` (현재 디렉터리)나 `..` (상위 디렉터리)를 사용하지 마세요.
- 각 섹션 내에서는 알파벳 순서로 나열해야 합니다.

```cpp
// vision/src/feature/surf.cpp
#include "vision/feature/surf.hpp"

#include <sys/types.h>  // C 시스템 헤더

#include <string>  // C++ 표준 라이브러리 헤더
#include <vector>

#include "opencv/feature/surf.hpp"  // 기타 라이브러리의 .hpp 파일

#include "vision/feature/base.hpp"  // 프로젝트의 .hpp 파일
```

### 4.2 스코핑

#### 스코핑 규칙 1: 네임스페이스

- **C++20 모듈 사용을 권장합니다**. 모듈을 사용하지 않는다면 네임스페이스를
  적극적으로 사용하세요.
- 네임스페이스는 충돌을 피하기 위해 프로젝트와 라이브러리 이름을 기반으로
  명명해야 합니다.
- 소스 파일의 상단에 배치하고 내부 링크를 지정하기 위해 익명 네임스페이스
  (`namespace {}`)를 사용하세요.
- `using namespace` 지시문은 `.cpp` 파일에서만 제한적으로 허용되며 헤더
  파일에서는 절대 사용해서는 안 됩니다.

```cpp
// GOOD: 헤더 파일
namespace my_project::my_module {
class MyClass { /*...*/ };
}

// GOOD: cc 파일
namespace my_project::my_module {
// ...
}

// BAD: 헤더 파일
using namespace std;
```

#### 스코핑 규칙 2: 익명 네임스페이스와 정적 변수

- `.cpp` 파일 내에서 외부로 노출될 필요가 없는 변수나 함수는 **익명
  네임스페이스** 안에 선언해야 합니다.
- 내부 링크를 위한 `static` 키워드 사용은 C++ 표준에서 deprecated되었으므로 익명
  네임스페이스를 사용하세요.

```cpp
// GOOD
namespace {
constexpr int kPrivateConstant = 100;

void PrivateFunction() {
  // ...
}
}  // namespace
```

#### 스코핑 규칙 3: 비멤버, 정적 멤버, 전역 함수

- **비멤버 함수**는 특정 클래스와 강하게 결합되지 않은 유틸리티 기능에
  사용됩니다.
- **정적 멤버 함수**는 클래스의 인스턴스 데이터에 접근할 필요가 없을 때
  사용됩니다.
- **전역 함수**는 가능한 한 피하고 네임스페이스로 그룹화하여 관리해야 합니다.
- 전역 오염을 방지하기 위해 항상 함수 선언을 네임스페이스 안에 배치하세요.

```cpp
// GOOD: 비멤버 함수 (유틸리티)
namespace string_utils {
std::vector<std::string> Split(std::string_view str, char delimiter);
}

// GOOD: 정적 멤버 함수
class File {
 public:
  static bool Exists(const std::string& path);
  // ...
};

// BAD: 전역 함수
bool FileExists(const std::string& path); // 네임스페이스로 감싸야 함
```

#### 스코핑 규칙 4: 지역 변수

- 변수를 **가능한 한 좁은 스코프**에서 선언하고 선언 시점에 초기화하세요.
- C++는 블록 내 어디서나 변수 선언을 허용하므로, 사용 직전에 선언하는 것이 좋은
  관례입니다.
- 루프 변수는 루프 문 내에서 선언하여 스코프를 제한하세요.

```cpp
// GOOD: 사용 직전에 변수를 선언하고 초기화
int i = f();
// ...
int j = g();

// BAD: 변수를 미리 선언
int i;
// ...
i = f();

// GOOD: 루프 변수
for (int i = 0; i < 10; ++i) {
  // ...
}
```

#### 스코핑 규칙 5: 정적 및 전역 변수

- **클래스 타입의 정적 및 전역 변수는 금지됩니다.**
- POD (Plain Old Data) 타입의 정적/전역 변수는 허용되지만, 컴파일 타임 상수로
  만들기 위해 `constexpr`로 선언하는 것을 강력히 권장합니다.
- 함수 레벨 정적 변수는 스레드 안전성 문제를 일으킬 수 있으므로 주의해서
  사용해야 합니다.

```cpp
// GOOD
constexpr int kMaxConnections = 10;
constexpr const char* kDefaultName = "Default";

// BAD: 클래스 타입의 전역 변수
std::string global_string = "Hello"; // 초기화 순서 문제를 일으킬 수 있음
```

### 4.3 클래스

#### 클래스 규칙 1: 생성자

- 생성자에서 실패할 수 있는 초기화(예: 파일 열기, 네트워크 연결)를 수행하지
  마세요.
- 대신 **2단계 초기화** 패턴(`Init()` 메서드나 팩토리 함수 등)을 사용하세요.
- 생성자에서 가상 함수를 호출하지 마세요. 파생 클래스의 오버라이드된 함수가 아닌
  기본 클래스의 함수가 호출됩니다.

```cpp
// GOOD: 2단계 초기화
class MyService {
 public:
  MyService();
  bool Init(); // 실패 가능한 초기화
 private:
  // ...
};

// 사용법
MyService service;
if (!service.Init()) {
  // 오류 처리
}
```

#### 클래스 규칙 2: 암시적 변환

- **단일 인수 생성자를 `explicit`로 선언**하여 의도하지 않은 암시적 변환을
  방지하세요.
- 예외는 복사/이동 생성자나 `std::initializer_list`를 받는 생성자입니다.

```cpp
// GOOD: explicit로 암시적 변환 방지
class MyClass {
 public:
  explicit MyClass(int value);
};

// BAD: int에서 MyClass로의 암시적 변환 허용
class MyClass {
 public:
  MyClass(int value);
};
```

#### 클래스 규칙 3: 복사 및 이동 가능한 타입

- 클래스를 **복사나 이동 가능**하게 만들려면 그 의미와 비용을 명확히 이해하고
  구현해야 합니다.
- **Rule of Five/Six**를 따르세요: 복사/이동 생성자, 복사/이동 대입 연산자,
  소멸자 중 하나라도 정의해야 한다면, 다른 필요한 연산들도 정의하거나
  `= default` 또는 `= delete`로 명시적으로 처리해야 합니다.
- 복사가 필요하지 않다면 복사 생성자와 대입 연산자를 `= delete`로 명시적으로
  삭제하세요.

```cpp
// GOOD: 복사 불가능한 클래스
class NonCopyable {
 public:
  NonCopyable(const NonCopyable&) = delete;
  NonCopyable& operator=(const NonCopyable&) = delete;
  // ...
};
```

#### 클래스 규칙 4: Structs vs. Classes

- **Structs**는 주로 **수동적 데이터 객체**에 사용하세요.
- **Classes**는 데이터와 함께 **불변성**이나 특정 기능을 제공하는 객체에
  사용하세요.
- struct의 모든 멤버는 `public`이어야 하며, 멤버 함수는 데이터 접근/설정을
  넘어서는 복잡한 로직을 포함해서는 안 됩니다.

```cpp
// GOOD: 수동적 데이터를 위한 Struct
struct Point {
  double x;
  double y;
};

// GOOD: 불변성을 가진 객체를 위한 Class
class Circle {
 public:
  Circle(Point center, double radius);
  double GetArea() const;
 private:
  bool IsValid() const { return radius_ > 0; } // 불변성
  Point center_;
  double radius_;
};
```

#### 클래스 규칙 5: 상속

- **상속보다 합성을 선호하세요**.
- 상속을 반드시 사용해야 한다면, **공용 상속**은 "is-a" 관계를 만족해야 합니다.
- 파생 클래스는 기본 클래스의 모든 인터페이스를 의미적으로 올바르게 구현해야
  합니다 (리스코프 치환 원칙).
- **다중 상속은 인터페이스 상속(순수 가상 클래스)에만 허용**되며, 구현 상속은
  피하세요.

```cpp
// GOOD: "is-a" 관계를 만족하는 상속
class Shape { ... };
class Circle : public Shape { ... };
```

#### 클래스 규칙 6: 연산자 오버로딩

- 연산자 오버로딩은 **직관적이고 일관되며 놀랍지 않을 때**만 사용하세요.
- 수학적 타입(복소수, 행렬)이나 스마트 포인터와 같은 잘 알려진 관용구에 대해서만
  제한적으로 허용됩니다.
- 오버로드된 연산자의 의미는 내장 타입의 연산자 의미와 일치해야 합니다 (예:
  `+`는 덧셈).
- 부작용이 있는 연산자 오버로딩은 금지됩니다.

```cpp
// GOOD: 수학적 타입에 대한 연산자 오버로딩
class Complex {
 public:
  Complex& operator+=(const Complex& rhs);
  // ...
};

inline Complex operator+(Complex lhs, const Complex& rhs) {
  lhs += rhs;
  return lhs;
}

// BAD: 직관적이지 않은 오버로딩
class Person {
 public:
  // '<<'가 무엇을 하는지 명확하지 않음 (이름 추가? 데이터 전송?)
  Person& operator<<(const std::string& name);
};
```

#### 클래스 규칙 7: 접근 제어

- **클래스의 데이터 멤버는 항상 `private`로 선언하세요**.
- `protected`는 주의해서 사용하세요. `protected` 멤버는 파생 클래스의 API의
  일부가 되며 캡슐화를 약화시킬 수 있습니다.
- `struct`를 제외하고는 `public` 멤버 변수 사용이 금지됩니다.

```cpp
// GOOD
class MyClass {
 public:
  int GetValue() const { return value_; }
 private:
  int value_;
};

// BAD
class MyClass {
 public:
  int value_; // 데이터 멤버를 public으로 노출
};
```

#### 클래스 규칙 8: 선언 순서

- 일관성을 유지하기 위해 클래스 내 선언을 다음 순서로 그룹화하세요:
  1. `public:` 섹션: 타입, 상수, 생성자, 소멸자, 공용 멤버 함수
  2. `protected:` 섹션
  3. `private:` 섹션: 타입, 상수, 비공개 멤버 함수, 데이터 멤버
- 이 순서는 독자가 클래스의 공용 인터페이스를 먼저 이해하는 데 도움이 됩니다.

```cpp
// GOOD
class MyClass {
 public:
  // 1. 타입, 상수
  using Ptr = std::unique_ptr<MyClass>;
  static constexpr int kDefaultValue = 0;

  // 2. 생성자, 소멸자, 팩토리 함수
  MyClass();
  ~MyClass();
  static Ptr Create();

  // 3. 공용 메서드
  void DoSomething();

 protected:
  // ...

 private:
  // 4. 비공개 멤버 함수
  void HelperFunction();

  // 5. 데이터 멤버
  int value_;
};
```

---

### 4.4 함수

#### 함수 규칙 1: 입력과 출력

- **출력을 반환 값으로 반환하는 것을 선호하세요.** C++11 이동 의미론과 컴파일러
  최적화(NRVO) 덕분에 값으로 반환하는 성능 비용이 크게 줄어들었습니다.
- **매개변수 순서**는 **입력 -> 입력/출력 -> 출력**이어야 합니다.
- **매개변수 타입 가이드**:
  - **입력**: 값(`T`) 또는 `const` 참조(`const T&`)를 사용하세요. 작거나 복사
    비용이 적은 타입은 값으로 전달하세요.
  - **입력/출력/출력**: `T*`를 사용하세요. 포인터를 사용하면 호출자에게 값이
    수정될 수 있음을 명확히 알립니다. `nullptr`이 유효한 값이 아니라면 `T&`를
    사용할 수 있습니다.

```cpp
// GOOD: 입력 -> 출력 순서, 포인터를 통한 출력
void Parse(std::string_view src, std::string* out);

// BAD: 출력 매개변수가 먼저 옴
void Parse(std::string* out, std::string_view src);

```

#### 함수 규칙 2: 짧은 함수 작성

- 함수는 **작고 단일 작업에 집중**해야 합니다.
- 함수가 20-40줄(주석과 빈 줄 제외)을 초과한다면, 분할할 수 있는지 고려해보세요.
- **근거**: 작은 함수는 이해하기 쉽고 테스트하기 쉬우며 재사용하기 쉽습니다.
  복잡한 로직을 여러 개의 작은 함수로 나누면 각 함수의 역할이 명확해지고 코드
  응집도가 높아집니다.

```cpp
// BAD: 하나의 함수가 검증, 필터링, 합계, 결과 저장과 같은 여러 작업을 수행
void ProcessData(const std::vector<int>& data) {
  // 1. 검증
  for (int value : data) {
    if (value < 0) {
      // 오류 처리
      return;
    }
  }

  // 2. 필터링
  std::vector<int> filtered_data;
  for (int value : data) {
    if (value > 0) {
      filtered_data.push_back(value);
    }
  }

  // 3. 합계
  int sum = 0;
  for (int value : filtered_data) {
    sum += value;
  }

  // 4. 결과 저장
  SaveResult(sum);
}

// GOOD: 각 함수가 별개의 작업으로 분리됨
bool ValidateData(const std::vector<int>& data) {
  for (int value : data) {
    if (value < 0) return false;
  }
  return true;
}

std::vector<int> FilterData(const std::vector<int>& data) {
  std::vector<int> filtered_data;
  for (int value : data) {
    if (value > 0) {
      filtered_data.push_back(value);
    }
  }
  return filtered_data;
}

int CalculateSum(const std::vector<int>& data) {
  int sum = 0;
  for (int value : data) {
    sum += value;
  }
  return sum;
}

void ProcessData(const std::vector<int>& data) {
  if (!ValidateData(data)) {
    return;
  }
  const auto filtered_data = FilterData(data);
  const int sum = CalculateSum(filtered_data);
  SaveResult(sum);
}
```

#### 함수 규칙 3: 함수 오버로딩

- **서로 다른 타입의 인수에 대해 동일한 의미적 연산을 수행할 때만 함수
  오버로딩을 사용하세요.**
- 호출자가 오버로드된 함수들 간의 차이를 명확히 이해할 수 있어야 합니다 (예:
  `Analyze(string_view)` vs `Analyze(span<const char>)`).
- `std::string_view`나 `std::span` 같은 추상화 타입을 사용하여 단순히 인수
  타입을 위한 오버로딩을 피하는 것이 권장됩니다.

#### 함수 규칙 4: 기본 인수

- **기본 인수는 신중하게 사용하고 비가상 함수에서만 사용하세요.**
- 기본 인수는 항상 동일하고 호출 지점의 컨텍스트에 의존하지 않을 때만 사용해야
  합니다.
- **비가상 함수에서만 기본 인수를 사용하세요.** 기본 인수는 정적 타입에
  바인딩되므로 동적 디스패치와 함께 사용하면 예상치 못한 동작을 일으킬 수
  있습니다.

```cpp
// GOOD: 비가상 함수의 기본 인수
void Log(std::string_view msg, LogLevel level = LogLevel::kInfo);

// BAD: 가상 함수의 기본 인수
class Base {
 public:
  virtual void Process(int value = 10) = 0;
};

class Derived : public Base {
 public:
  void Process(int value = 20) override; // 호출 지점에 따라 기본값이 달라져 혼란을 야기
};
```

#### 함수 규칙 5: 후행 반환 타입 구문

- **기본적으로 전통적인 반환 타입 구문을 사용하세요.**
- **후행 반환 타입(`auto ... -> Type`)**은 제한적인 목적에만 사용하세요:
  1. 람다 표현식에서 반환 타입을 명시적으로 지정해야 할 때
  2. 반환 타입이 매개변수에 의존하는 복잡한 템플릿 함수에서 가독성을 향상시킬 때

```cpp
// GOOD: 템플릿 의존 반환 타입
template <typename T, typename U>
auto Add(T t, U u) -> decltype(t + u);

// GOOD: 람다의 반환 타입 명시적 지정
auto my_lambda = [](int x) -> double { return x * 1.5; };
```

### 4.5 주석

#### 주석 규칙 1: 주석 스타일

- **`//` 스타일 주석을 사용하세요.** 파일 상단의 저작권 정보나 주석 처리된 코드
  블록을 제외하고는 C 스타일 `/* ... */` 주석을 사용하지 마세요.
- 주석은 명확하고 전문적인 문장으로 작성하고 마침표로 끝내야 합니다.

#### 주석 규칙 2: 무엇을 주석으로 달 것인가

- 주석은 코드가 **'무엇을' 하는지가 아니라 '왜' 하는지**를 설명해야 합니다. 코드
  자체가 그 동작을 명확히 보여주어야 합니다.
- **함수 주석**: 공용 API 함수의 선언에서 함수가 무엇을 하는지, 인수의 의미와
  제약사항, 반환 값을 자세히 설명하세요. 복잡한 내부 동작이나 부작용이 있다면
  명시하세요.
- **클래스 주석**: 클래스의 역할과 책임, 사용 예제, 스레드 안전성을 설명하세요.
- **변수 주석**: 중요한 멤버 변수나 전역 상수의 목적과 의미를 설명하세요.
- **구현 주석**: 코드 블록에서 까다로운 부분이나 복잡한 알고리즘을 설명하세요.
  최적화를 위해 의도적으로 복잡하게 작성된 코드에는 반드시 주석을 추가해야
  합니다.

```cpp
// GOOD: 설계 의도를 설명하는 주석
// 데이터가 정렬되어 있고 평균 검색 성능이 O(log n)으로
// 매우 빠르기 때문에 이진 검색을 사용합니다.
int value = binary_search(data, key);

// BAD: 코드를 단순히 설명하는 불필요한 주석
// i를 1 증가시킵니다.
i++;
```

#### 주석 규칙 3: TODO 주석

- `TODO` 주석은 임시 코드, 단기 해결책, 또는 개선이 필요한 영역을 표시하는 데
  사용됩니다.
- **`TODO(username): message` 형식**을 따르세요. `username`은 담당자의
  식별자이고, `message`는 해야 할 일을 설명합니다.

```cpp
// TODO(movingChurch): 이 부분은 향후 더 효율적인 알고리즘으로 교체해야 합니다.
```

#### 주석 규칙 4: 공용 API를 위한 Doxygen

- 헤더 파일에 선언된 모든 공용 API(클래스, 함수, 상수 등)는 API 문서화를
  지원하기 위해 **Doxygen** 스타일 주석을 가져야 합니다.
- `@brief`, `@param`, `@return`, `@details` 같은 태그를 사용하여 API의 사용법과
  동작을 명확히 설명하세요.

```cpp
/**
 * @brief 사용자의 프로필 정보를 업데이트합니다.
 * @details 이 함수는 데이터베이스에 접근하여 사용자 프로필을 업데이트합니다.
 *          네트워크 지연이 발생할 수 있습니다.
 * @param user_id 업데이트할 사용자의 고유 ID
 * @param profile 새로운 프로필 정보
 * @return 성공 시 true, 데이터베이스 오류나 사용자를 찾을 수 없는 경우 false
 */
bool UpdateUserProfile(int user_id, const UserProfile& profile);
```

### 4.6 예외 처리

- **예외는 권장되지 않습니다.**
- 예외는 **진정으로 예외적인 상황**, 즉 프로그램이 정상적인 흐름을 계속할 수
  없는 치명적인 오류에만 사용해야 합니다.
- 제어 흐름의 일부로 예외를 사용해서는 안 됩니다.

#### 예외 규칙 1: 예외 사용

- **장점**:
  - 예외는 일반적인 코드 흐름에서 오류 처리 코드를 분리하여 가독성을 향상시킬 수
    있습니다.
  - 함수 호출 스택을 풀어내어 적절한 핸들러에서 오류를 처리할 수 있게 합니다.
- **단점**:
  - 예외가 발생하면 코드의 실행 경로를 추적하기 어려워집니다.
  - 예외 안전성을 보장하는 코드를 작성하는 것은 복잡하고 어렵습니다(RAII 패턴이
    필수적).
  - 성능에 민감한 코드에서는 예외 처리 비용이 부담이 될 수 있습니다.

#### 예외 규칙 2: `noexcept`

- **예외를 절대 던지지 않는 함수는 `noexcept`로 지정하는 것을 강력히
  권장합니다**.
- `noexcept`는 컴파일러가 더 나은 최적화를 수행하도록 도우며 API 사용자에게
  함수가 예외를 던지지 않음을 명확히 알립니다.
- 이동 생성자, 이동 대입 연산자, 소멸자는 반드시 `noexcept`여야 합니다.

```cpp
// GOOD
void MyFunction() noexcept {
  // ...
}
```

#### 예외 규칙 3: 오류 처리 방법

- 예외 대신 **오류를 값으로 반환하는 것을 선호하세요**.
  - **`std::optional<T>`**: 값이 없을 수 있을 때 사용 (예: 객체 검색 실패)
  - **`std::pair<T, bool>` 또는 `struct`**: 성공/실패 상태와 함께 값을 반환
  - **`std::variant<T, ErrorCode>`** (C++17 이후): 성공 값이나 다양한 오류
    코드를 나타내는 데 유용
  - **Status Code**: 명시적인 enum을 사용하여 오류 상태를 정의하고 반환

```cpp
// GOOD: std::optional을 사용한 오류 처리
std::optional<User> FindUser(int user_id) noexcept;

if (auto user = FindUser(123)) {
  // 성공
  ProcessUser(*user);
} else {
  // 실패
  LogError("User not found");
}
```

---

## 5. 모범 사례

설명: 현대 C++ 기능을 효과적으로 사용하고 일반적인 함정을 피하기 위한 모범
사례입니다.

### 5.1 메모리 및 리소스 관리

#### 모범 사례 규칙 1: 스마트 포인터를 사용하여 소유권을 명확히 하세요

- **규칙**: `new`와 `delete`를 직접 사용하는 대신, `std::unique_ptr`,
  `std::shared_ptr`, `std::weak_ptr` 같은 스마트 포인터를 사용하여 리소스
  소유권을 명확히 표현하세요. RAII (Resource Acquisition Is Initialization)
  패턴을 적극 활용하여 리소스 누수를 방지하세요.
- **근거**: 스마트 포인터는 객체의 생명주기를 자동으로 관리하여 메모리 누수와
  중복 해제 같은 일반적인 버그를 방지하고 코드 안정성을 높입니다.
- **세부사항**:
  - `std::unique_ptr`: 고유 소유권을 표현할 때 사용
  - `std::shared_ptr`: 공유 소유권이 필요할 때 사용하되, 순환 참조 문제를 피하기
    위해 `std::weak_ptr`과 함께 사용
  - 객체 생성 시 `std::make_unique`와 `std::make_shared` 사용을 권장

```cpp
// GOOD: 스마트 포인터 사용
void ProcessWidget(std::unique_ptr<Widget> widget) { /* ... */ }

auto widget = std::make_unique<Widget>();
ProcessWidget(std::move(widget)); // 소유권 이전

// BAD: new/delete 직접 사용
Widget* raw_ptr = new Widget();
ProcessWidget(raw_ptr); // 컴파일 오류, 소유권 이전이 명시적이지 않음
delete raw_ptr; // 잊기 쉬움
```

### 5.2 타입 및 선언

#### 모범 사례 규칙 2: `const`와 `constexpr`을 적극 활용하세요

- **규칙**: 변하지 않는 데이터는 `const`로 선언하고, 컴파일 타임에 결정될 수
  있는 상수는 `constexpr`로 선언하세요. 멤버 함수가 객체의 논리적 상태를
  변경하지 않는다면 `const` 한정자를 추가하세요.
- **근거**: 불변성을 명시하면 코드의 의도가 명확해지고 컴파일러가 오류를 찾거나
  최적화를 수행하는 데 도움이 됩니다.

```cpp
// GOOD
constexpr int kMaxBufferSize = 1024;
const std::string kDefaultUserName = "guest";

class DataProcessor {
 public:
  int GetRecordCount() const; // 객체 상태를 변경하지 않음
 private:
  std::vector<Record> records_;
};
```

#### 모범 사례 규칙 3: 가독성을 향상시킬 때만 타입 추론(`auto`)을 사용하세요

- **규칙**: 반복자나 복잡한 템플릿 타입 같이 타입 이름이 길고 명확할 때 코드를
  더 간결하게 만들기 위해 `auto`를 사용하세요. 초기화 표현식만으로는 타입을
  명확히 이해할 수 없을 때는 `auto` 사용을 피하고 타입을 명시적으로 작성하세요.
- **근거**: `auto`의 남용은 코드 명확성을 해치고 API의 의도를 이해하기 어렵게
  만들 수 있습니다.

```cpp
// GOOD: 반복자나 복잡한 타입에 사용
std::map<std::string, std::vector<int>> my_map;
for (auto it = my_map.cbegin(); it != my_map.cend(); ++it) {
  // ...
}

// BAD: 타입이 명확하지 않을 때
auto result = GetResult(); // GetResult()의 반환 타입이 불분명

// GOOD: 명확성을 위해 타입 지정
int result = GetResult();
```

#### 모범 사례 규칙 4: C 스타일 캐스트 대신 C++ 캐스트를 사용하세요

- **규칙**: C 스타일 캐스트(`(type)value`)는 의도가 불분명하고 위험하므로 사용이
  금지됩니다. 대신 `static_cast`, `const_cast`, `reinterpret_cast`,
  `dynamic_cast` 같은 목적에 맞는 C++ 캐스트를 사용하세요.
- **근거**: C++ 캐스트는 캐스트의 의도를 명확히 드러내며 컴파일 타임에 더 안전한
  타입 검사를 제공합니다.

```cpp
// GOOD
float value = 3.14f;
int integer_value = static_cast<int>(value);

const char* c_str = "hello";
char* non_const_str = const_cast<char*>(c_str);

// BAD
int another_value = (int)value; // C 스타일 캐스트
```

#### 모범 사례 규칙 5: 고정 폭 정수 타입을 사용하세요

- **규칙**: 플랫폼에 따라 크기가 달라질 수 있는 `int`와 `long` 대신, 보장된
  크기가 필요할 때는 `<cstdint>`의 `int32_t`, `uint64_t` 등을 사용하세요.
- **근거**: 고정 폭 정수 타입은 코드의 이식성과 명확성을 향상시킵니다.

```cpp
// GOOD
#include <cstdint>

int64_t large_value = 1'000'000'000;

// BAD
long long ambiguous_value = 1'000'000'000; // 플랫폼에 따라 크기가 달라질 수 있음
```

### 5.3 제어 흐름

#### 모범 사례 규칙 6: 범위 기반 for 루프를 사용하세요

- **규칙**: 컨테이너의 모든 요소를 반복할 때는 인덱스 기반 `for` 루프 대신 범위
  기반 `for` 루프를 사용하세요.
- **근거**: 코드를 더 간결하게 만들고 반복자나 인덱스 관리에서 발생할 수 있는
  오류를 줄입니다.

```cpp
// GOOD
std::vector<int> numbers = {1, 2, 3, 4, 5};
for (int number : numbers) {
  std::cout << number;
}

// BAD
for (auto it = numbers.begin(); it != numbers.end(); ++it) {
  std::cout << *it;
}
```

#### 모범 사례 규칙 7: `switch` 문은 `default`를 포함하고 모든 `case`를 처리해야 합니다

- **규칙**: `switch` 문은 항상 `default` 레이블을 포함해야 합니다.
  `enum class`와 함께 사용할 때는 모든 열거자를 처리하는 것이 원칙이며, 의도적인
  fallthrough에는 `[[fallthrough]]` 속성을 명시해야 합니다.
- **근거**: 모든 경우를 처리하도록 강제하여 버그를 줄이고 의도하지 않은
  fallthrough를 방지합니다.

```cpp
enum class Color { kRed, kGreen, kBlue };

void HandleColor(Color color) {
  switch (color) {
    case Color::kRed:
      // ...
      break;
    case Color::kGreen:
      // ...
      break;
    case Color::kBlue:
      // ...
      break;
    default: // 모든 enum 값을 처리했어도 default가 필요
      // 이 경우는 발생하지 않아야 함
      assert(false);
  }
}
```

### 5.4 기타 주제

#### 모범 사례 규칙 8: 전처리기 매크로 사용을 최소화하세요

- **규칙**: 매크로 대신 `constexpr` 변수, 인라인 함수, 템플릿 등을 사용하세요.
  매크로는 네임스페이스와 스코프를 무시하여 예상치 못한 문제를 일으킬 수
  있습니다.
- **근거**: 디버깅을 어렵게 만들고 이름 충돌 같은 부작용을 일으킬 수 있습니다.

```cpp
// GOOD
constexpr int kMaxItems = 100;
template<typename T> T Max(T a, T b) { return a > b ? a : b; }

// BAD
#define MAX_ITEMS 100
#define MAX(a, b) ((a) > (b) ? (a) : (b)) // 부작용 위험
```

#### 모범 사례 규칙 9: RTTI (Run-Time Type Information) 사용을 피하세요

- **규칙**: 단위 테스트 같은 제한적인 경우를 제외하고는 `typeid`와
  `dynamic_cast` 같은 RTTI 기능 사용을 피하세요.
- **근거**: RTTI 사용은 종종 설계 결함을 나타냅니다. 타입에 따른 분기가
  필요하다면 가상 함수나 Visitor 패턴 같은 다형적 설계를 고려하는 것이 좋습니다.

```cpp
// BAD: RTTI 사용
void ProcessShape(Shape* shape) {
  if (auto* circle = dynamic_cast<Circle*>(shape)) {
    // Circle 처리
  } else if (auto* square = dynamic_cast<Square*>(shape)) {
    // Square 처리
  }
}

// GOOD: 가상 함수 사용 (다형적 설계)
class Shape {
 public:
  virtual ~Shape() = default;
  virtual void Draw() const = 0;
};

class Circle : public Shape {
 public:
  void Draw() const override { /* ... */ }
};

void ProcessShape(const Shape& shape) {
  shape.Draw();
}
```

#### 모범 사례 규칙 10: Boost 라이브러리는 신중하게 사용하세요

- **규칙**: 표준 라이브러리로 대체할 수 없는 기능이 필요할 때만 Boost
  라이브러리를 사용하세요.
- **근거**: 외부 의존성을 최소화하고 코드 이식성을 높이기 위해 표준 라이브러리를
  우선시합니다.

```cpp
// GOOD: 표준 라이브러리에 기능이 있을 때
#include <filesystem> // C++17
namespace fs = std::filesystem;
fs::path p("/path/to/file");

// BAD: 표준 라이브러리로 대체 가능할 때 Boost 사용
#include <boost/filesystem.hpp>
namespace fs = boost::filesystem;
fs::path p("/path/to/file");

// GOOD: 표준에 없는 기능이 필요할 때
#include <boost/uuid/uuid.hpp> // 표준에 없는 UUID 기능
#include <boost/uuid/uuid_generators.hpp>
boost::uuids::uuid u = boost::uuids::random_generator()();
```
