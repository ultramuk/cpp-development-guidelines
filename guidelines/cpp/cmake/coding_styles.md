# CMake 코딩 스타일 규칙

Version v1.0 Created 2025-06-26 Owner @movingChurch

---

## 0. 개요

- **목적** 프로젝트 전반에 걸쳐 CMake 스크립트의 일관성, 가독성, 유지보수성을
  보장합니다.
- **범위** 이 저장소 내의 모든 `CMakeLists.txt` 및 `*.cmake` 파일.
- **대상** 이 프로젝트에 기여하는 모든 개발자.

---

## 1. 목차

1. [핵심 원칙](#2-핵심-원칙)
2. [형식](#3-형식)
3. [스타일 규칙](#4-스타일-규칙)

---

## 2. 핵심 원칙

### 원칙 1 현대적이고 타겟 중심적인 CMake 선호

- **범위** 모든 타겟 정의 및 속성 수정.
- **근거** `target_*` 명령어를 사용하면 속성을 필요로 하는 타겟에 명시적으로
  연결하여 모듈성, 캡슐화, 명확성이 향상됩니다. 이는 오래된 디렉토리 기반
  명령어에서 흔히 발생하는 부작용과 숨겨진 의존성을 피할 수 있습니다.

### 원칙 2 자체 문서화 코드 작성

- **범위** 모든 변수, 함수, 타겟.
- **근거** 명확하고 설명적인 이름은 설명적 주석의 필요성을 줄이고, 빌드 로직을
  이해하고 유지보수하기 쉽게 만듭니다.

### 원칙 3 축약어 사용 금지

- **범위** 모든 식별자(변수, 함수, 타겟 등).
- **근거** 완전한 단어를 사용하면 명확성이 보장되어, 코드를 처음 접하는 사람도
  그 의도를 쉽게 파악할 수 있습니다.

### 원칙 4 의미적으로 명확한 이름 사용

- **범위** 모든 식별자.
- **근거** 이름은 요소의 목적이나 내용을 명확히 설명해야 합니다. 이는 코드의
  역할을 반영하고 빌드 프로세스를 이해하는 데 도움이 됩니다.

---

## 3. 형식

> **설명** 포매터와 린터에 의해 강제될 수 있는 규칙을 포함하여 일관된 모양과
> 느낌을 보장합니다.

### 3.1 네이밍 컨벤션

| 코드 요소          | 네이밍 스타일                 | 예시                            |
| :----------------- | :---------------------------- | :------------------------------ |
| Commands           | `lowercase`                   | `project()`, `add_executable()` |
| Variables (Local)  | `lower_case_with_underscores` | `my_local_variable`             |
| Variables (Global) | `UPPER_CASE_WITH_UNDERSCORES` | `MY_PROJECT_VERSION`            |
| Functions/Macros   | `lower_case_with_underscores` | `my_custom_function()`          |
| Targets            | `PascalCase`                  | `MyExecutable`, `MyLibrary`     |
| Properties         | `UPPERCASE`                   | `CXX_STANDARD`                  |

### 3.2 형식 규칙

#### 형식 규칙 1 모든 명령어 이름은 소문자 사용

- **범위** 모든 CMake 명령어.
- **근거** CMake 명령어는 대소문자를 구분하지 않지만, 일관된 스타일이 가독성을
  향상시킵니다.

```cmake
# 좋은 예
project(MyProject)
add_executable(MyTarget main.cpp)

# 나쁜 예
PROJECT(MyProject)
Add_Executable(MyTarget main.cpp)
```

#### 형식 규칙 2 2개 공백으로 들여쓰기

- **범위** 모든 들여쓰기 블록.
- **근거** 탭 너비 설정에 의존하지 않고 일관된 들여쓰기를 보장합니다.

```cmake
# 좋은 예
if(CONDITION)
  message("2개 공백으로 들여쓰기")
endif()

# 나쁜 예
if(CONDITION)
    message("4개 공백으로 들여쓰기")
endif()
```

#### 형식 규칙 3 줄 길이는 100자 미만으로 유지

- **범위** 모든 코드 줄.
- **근거** 특히 분할 화면이나 터미널 환경에서 가독성을 향상시킵니다.

---

## 4. 스타일 규칙

### 4.1 명령어 사용법

#### 명령어 사용법 규칙 1 다중 인수 명령어는 가독성을 위해 구조화

- **범위** `target_link_libraries`와 같은 다중 인수를 가진 명령어.
- **근거** 각 인수를 새 줄에 배치하면 의존성과 속성을 스캔하기 쉬워집니다.

```cmake
# 좋은 예
target_link_libraries(MyTarget
  PUBLIC
    MyLibrary1
  PRIVATE
    MyLibrary2
)

# 나쁜 예
target_link_libraries(MyTarget PUBLIC MyLibrary1 PRIVATE MyLibrary2)
```

#### 명령어 사용법 규칙 2 항상 `PUBLIC`/`PRIVATE`/`INTERFACE` 명시

- **범위** 가시성 키워드를 허용하는 모든 `target_*` 명령어.
- **근거** 의존성과 속성의 범위를 명시적으로 표시하면 모호함을 방지하고 올바르게
  전파되도록 보장합니다.

```cmake
# 좋은 예
target_include_directories(MyLibrary
  INTERFACE
    "${CMAKE_CURRENT_SOURCE_DIR}/include"
)

# 나쁜 예 (기본값이 PUBLIC이며, 의도하지 않을 수 있음)
target_include_directories(MyLibrary
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
```

### 4.2 파일 구조

#### 파일 구조 규칙 1 `CMakeLists.txt`를 논리적 섹션으로 구성

- **범위** 모든 `CMakeLists.txt` 파일.
- **근거** 일관된 구조는 파일을 예측 가능하고 탐색하기 쉽게 만듭니다.

```cmake
# 좋은 예
cmake_minimum_required(VERSION 3.15)
project(MyProject LANGUAGES CXX)

# --- Options
option(BUILD_TESTS "Build the tests" ON)

# --- Dependencies
find_package(fmt REQUIRED)

# --- Targets
add_library(MyLibrary my_library.cpp)

# --- Target Properties
target_link_libraries(MyLibrary PUBLIC fmt::fmt)

# --- Testing
if(BUILD_TESTS)
  # ...
endif()
```

### 4.3 변수

#### 변수 규칙 1 전역 변수 사용 최소화

- **범위** 변수 선언.
- **근거** 전역 변수는 숨겨진 의존성을 만듭니다. 함수 인수를 통해 변수를
  전달하거나 타겟 속성을 사용하는 것을 선호합니다.

```cmake
# 좋은 예
# 속성이 타겟과 함께 캡슐화됨
target_compile_definitions(MyTarget PRIVATE MY_DEFINITION)

# 나쁜 예
# 디렉토리의 모든 후속 타겟에 영향을 미침
add_compile_definitions(MY_DEFINITION)
```

### 4.4 네이밍 원칙

#### 네이밍 원칙 규칙 1 축약어 대신 완전한 단어 사용

- **범위** 모든 식별자.
- **근거** 명확성을 보장하고 코드의 의도를 쉽게 파악할 수 있게 만듭니다.

```cmake
# 좋은 예
set(source_directory ${CMAKE_CURRENT_SOURCE_DIR}/src)

# 나쁜 예
set(src_dir ${CMAKE_CURRENT_SOURCE_DIR}/src)
```

#### 네이밍 원칙 규칙 2 이름은 목적과 내용을 명확히 설명해야 함

- **범위** 모든 식별자.
- **근거** 자체 설명적인 이름은 주석의 필요성을 줄이고 유지보수성을
  향상시킵니다.

```cmake
# 좋은 예
set(executable_sources
  main.cpp
  utils.cpp
)

# 나쁜 예
set(file_list
  main.cpp
  utils.cpp
)
```
