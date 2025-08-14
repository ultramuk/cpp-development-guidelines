# C++ 테스트 계획 및 가이드라인

버전 1.0 날짜: 2025-07-01 작성자: @movingChurch

---

## 1. 개요

이 문서는 일관성, 가독성, 유지보수성을 보장하기 위한 C++ 테스트 코드 작성의 코딩
표준과 모범 사례를 정의합니다.

우리의 테스트 철학은 "테스트는 시스템 동작의 살아있는 문서"입니다. 따라서 모든
테스트는 명확하고, 읽기 쉽고, 독립적이며, 반복 가능해야 합니다.

## 2. 테스트 환경

- **테스트 프레임워크**: `Catch2`
- **테스트 러너**: `CTest`
- **코드 커버리지**: `gcovr`
- **CI/CD 통합**: 빌드 중 CMake가 자동으로 테스트를 발견하고 등록합니다. 빌드 후
  명령어가 CTest를 통해 등록된 모든 테스트를 실행합니다. 코드 커버리지 분석이
  활성화된 경우 `gcovr`이 실행되며, 커버리지 메트릭이 요구사항을 충족하지 못할
  경우 빌드가 실패합니다.

## 3. 테스트 유형

### 3.1 단위 테스트

- **목적**: 개별 컴포넌트나 함수를 독립적으로 검증합니다.
- **위치**: `tests/unit/`
- **핵심 원칙**:
  - 테스트는 독립적이고 반복 가능해야 합니다.
  - 테스트는 Arrange-Act-Assert (AAA) 패턴을 따라야 합니다.
  - `TEST_CASE`의 태그는 자동 발견을 위해 파일명과 일치해야 합니다.

### 3.2 통합 테스트

- **목적**: 여러 컴포넌트가 예상대로 함께 작동하는지 검증합니다.
- **위치**: `tests/integration/`
- **핵심 원칙**:
  - 모듈 간 상호작용에 중점을 둡니다.
  - 실제 데이터베이스나 외부 시스템을 사용할 수 있지만, 테스트 전용 데이터와
    환경으로 격리되어야 합니다.

### 3.3 End-to-End 테스트

- **목적**: 처음부터 끝까지 완전한 사용자 시나리오를 시뮬레이션합니다.
- **위치**: `tests/e2e/`
- **핵심 원칙**:
  - 프로덕션 환경을 모방하는 전용 테스트 환경을 사용합니다.
  - 중요한 사용자 워크플로우를 다룹니다.

### 3.4 런타임 테스트

- **목적**: 프로그램 실행 중 발생할 수 있는 성능, 안정성, 리소스 사용량 등의
  비기능적 측면을 검증합니다.
- **위치**: `tests/runtime/`
- **핵심 원칙**:
  - 성능 테스트, 부하 테스트, 메모리 누수 감지를 포함합니다.
  - 특정 시나리오에서 시스템 동작을 측정하고 분석합니다.

## 4. 테스트 케이스 작성 방법

### 4.1 명명 규칙

- **규칙**: 일관성을 유지하고 자동화된 테스트 등록 시스템을 지원하기 위해 아래의
  명명 규칙을 따르세요.

| 요소             | 형식             | 예시                          |
| :--------------- | :--------------- | :---------------------------- |
| 테스트 파일      | `snake_case.cpp` | `my_feature.cpp`              |
| `TEST_CASE` 태그 | `[feature_path]` | `[my_feature]`                |
| `TEST_CASE` 이름 | 설명적인 문장    | `"My new feature validation"` |

- **규칙**: `TEST_CASE` 태그는 `tests/<type>/` 디렉터리 이후의 남은 경로를
  반영해야 합니다. 예를 들어, `tests/unit/my_feature.cpp`의 태그는
  `[my_feature]`이고, `tests/unit/core/utils.cpp`의 경우 `[core][utils]`입니다.
  이는 빌드 시스템이 자동으로 테스트를 발견하고, 그룹화하며, 올바르게 실행하기
  위해 **필수**입니다.

### 4.2 구조 (Arrange-Act-Assert)

- **Arrange**: 테스트 전제 조건을 설정합니다 (예: 객체 생성, 입력 데이터).
- **Act**: 테스트할 코드를 실행합니다.
- **Assert**: 결과가 예상과 일치하는지 확인합니다.

```cpp
// 좋은 예시
// 파일 경로: tests/unit/calculator_test.cpp
TEST_CASE("Calculator adds two positive numbers", "[calculator]") {
    // Arrange: 테스트를 위한 객체와 입력 값을 준비합니다.
    Calculator calculator;
    const int Augend = 2;
    const int Addend = 3;
    const int ExpectedSum = 5;

    // Act: 테스트할 함수를 실행합니다.
    const int ActualSum = calculator.Add(Augend, Addend);

    // Assert: 실제 결과가 예상 결과와 일치하는지 확인합니다.
    REQUIRE(ActualSum == ExpectedSum);
}
```

### 4.3 단언문

- **`REQUIRE`**: 중요한 검사에 사용합니다. 실패 시 테스트 케이스가 즉시
  중단됩니다. 단언문이 실패하면 나머지 테스트가 의미 없어지는 조건에 사용합니다.
- **`CHECK`**: 덜 중요한 검사에 사용합니다. 실패해도 테스트 케이스가 계속
  진행되어 한 번의 실행에서 모든 실패한 단언문을 볼 수 있습니다.

```cpp
// 좋은 예시
// 파일 경로: tests/unit/user_profile_test.cpp
TEST_CASE("User profile validation", "[user_profile]") {
    // Arrange
    const UserProfile Profile = CreateUserProfile("test_user", 25);

    // Assert
    REQUIRE(Profile.IsActive()); // 사용자가 활성화되지 않으면 나머지 속성 검사는 의미가 없습니다.

    CHECK(Profile.GetUsername() == "test_user"); // IsActive()가 실패해도 이 검사는 실행됩니다.
    CHECK(Profile.GetAge() == 25); // GetUsername() 검사가 실패해도 이 검사는 실행됩니다.
}
```

### 4.4 테스트 품질 표준

- **규칙 1: 코드 커버리지 목표를 충족해야 합니다.**
  - **함수 커버리지**: 100%
  - **라인 커버리지**: 80% 이상
  - **근거**: 높은 커버리지는 테스트되지 않은 코드를 최소화하여 잠재적 버그를
    줄이고 코드 신뢰성을 높입니다. 빌드 시스템은 이러한 표준이 충족되지 않으면
    실패하도록 구성됩니다.

- **규칙 2: 랜덤 값을 사용한 반복적 테스트를 지향합니다.**
  - **설명**: 테스트는 고정 값에만 의존하지 않아야 합니다. 랜덤 데이터를 사용한
    반복적 테스트를 통해 다양한 입력 범위에서 동작을 검증하세요.
  - **근거**: 랜덤 테스트는 개발자가 예상하지 못한 에지 케이스를 발견하는 데
    효과적이며 코드 견고성을 보장합니다. Catch2의 `GENERATE` 매크로나 유사한
    기법을 사용하는 것을 권장합니다.

### 4.5 고급 테스트 기법

이 섹션에서는 실제 프로젝트에서 발생하는 복잡한 상황을 해결하는 실용적인 테스트
기법을 소개합니다.

#### 4.5.1 의존성 격리를 위한 모킹

- **문제**: 테스트할 코드가 데이터베이스, 네트워크, 파일 시스템과 같은 외부
  시스템에 의존하는 경우, 순수한 단위 테스트가 어려워집니다. 테스트 결과가 외부
  시스템의 상태에 따라 달라질 수 있으며, 테스트 실행이 느릴 수 있습니다.
- **해결책**: **Mock 객체**를 사용하여 외부 의존성을 제어 가능한 가짜 객체로
  대체합니다. 이를 통해 테스트 대상을 완전히 격리하고 예측 가능한 환경에서
  테스트할 수 있습니다. 특정 모킹 프레임워크에 의존하기보다는 인터페이스를
  사용한 수동 모킹을 작성하는 것을 권장합니다. 이는 코드의 의존성 구조를
  명확하게 하고 추가 라이브러리의 학습 곡선을 줄입니다.
- **예시**: `DataProcessor`가 데이터를 처리하고 저장하기 위해 `IDataStorage`
  인터페이스에 의존한다고 가정합니다.

```cpp
// 예시용 간단한 User 클래스
class User {
public:
    User() = default;
    User(std::string id, std::string name) : id_(std::move(id)), name_(std::move(name)) {}

    const std::string& GetId() const { return id_; }
    const std::string& GetName() const { return name_; }

    bool operator==(const User& other) const {
        return id_ == other.id_ && name_ == other.name_;
    }

private:
    std::string id_;
    std::string name_;
};

// 1. 테스트 대상이 의존하는 리포지토리 인터페이스
class IUserRepository {
public:
    virtual ~IUserRepository() = default;
    virtual bool Save(const User& user) = 0;
    virtual User FindById(const std::string& user_id) = 0;
};

// 2. 인터페이스를 사용하는 테스트할 클래스
class UserManager {
public:
    explicit UserManager(IUserRepository& repository) : repository_(repository) {}

    bool CreateUser(const std::string& user_id, const std::string& name) {
        if (name.empty()) {
            return false; // 이름이 비어있으면 실패
        }
        User new_user(user_id, name);
        return repository_.Save(new_user);
    }

private:
    IUserRepository& repository_;
};

// 3. 수동으로 작성한 모킹 리포지토리
class MockUserRepository : public IUserRepository {
public:
    User last_saved_user_;
    int save_call_count_{0};

    bool Save(const User& user) override {
        last_saved_user_ = user;
        save_call_count_++;
        return true; // 테스트 목적으로 항상 true 반환
    }

    User FindById(const std::string& user_id) override {
        // 테스트 목적으로 항상 모킹 사용자 반환
        if (user_id == last_saved_user_.GetId()) {
            return last_saved_user_;
        }
        return User("mock_id", "mock_user");
    }
};

// 4. 모킹 객체를 사용하는 테스트 케이스
// 파일 경로: tests/unit/user_manager_test.cpp
TEST_CASE("UserManager creates a valid user", "[user_manager]") {
    // Arrange
    MockUserRepository mock_repo;
    UserManager user_manager(mock_repo);
    const std::string UserId = "user123";
    const std::string UserName = "John Doe";
    const User ExpectedUser(UserId, UserName);

    // Act
    const bool IsUserCreated = user_manager.CreateUser(UserId, UserName);

    // Assert
    REQUIRE(IsUserCreated == true);
    REQUIRE(mock_repo.save_call_count_ == 1);
    REQUIRE(mock_repo.last_saved_user_ == ExpectedUser);
}
```

#### 4.5.2 데이터 기반 테스트

- **설명**: `4.4`에서 언급했듯이 다양한 입력으로 테스트하면 코드 견고성이
  향상됩니다. Catch2의 `GENERATE` 매크로를 사용하면 여러 입력 값을 간결하게
  테스트할 수 있습니다. `GENERATE`를 포함하는 테스트 케이스는 각 값에 대해
  독립적으로 실행됩니다.
- **예시**: 여러 입력과 예상 출력 쌍으로 함수를 검증합니다.

```cpp
// 파일 경로: tests/unit/math_utils_test.cpp
TEST_CASE("Addition with various inputs", "[math_utils]") {
    // Arrange: 피연산자와 예상 결과를 준비합니다.
    auto [augend, addend, expected_sum] = GENERATE(
        std::make_tuple(1, 2, 3),
        std::make_tuple(-1, 1, 0),
        std::make_tuple(0, 0, 0),
        std::make_tuple(100, 200, 300)
    );

    // Act: 덧셈을 수행합니다.
    const int ActualSum = MathUtils::Add(augend, addend);

    // Assert: 실제 합이 예상 합과 일치하는지 확인합니다.
    REQUIRE(ActualSum == expected_sum);
}
```

#### 4.5.3 통합 및 E2E 테스트 예시

- **통합 테스트 예시**: 둘 이상의 실제 모듈 간 상호작용을 검증합니다. 여기서는
  `ConfigManager`가 실제 파일 시스템에서 설정을 올바르게 읽는 시나리오를
  테스트합니다.

```cpp
// 파일 경로: tests/integration/config_manager_test.cpp
#include <fstream>

TEST_CASE("ConfigManager loads settings from file", "[integration][config]") {
    // Arrange: 테스트 구성 파일을 생성합니다.
    const std::string ConfigPath = "test_config.ini";
    std::ofstream config_file(ConfigPath);
    config_file << "[network]\n";
    config_file << "host = 127.0.0.1\n";
    config_file << "port = 8080\n";
    config_file.close();

    ConfigManager config_manager;

    // Act: 구성 파일을 로드합니다.
    const bool Success = config_manager.LoadFromFile(ConfigPath);

    // Assert: 로드 성공과 실제 값을 확인합니다.
    REQUIRE(Success == true);
    REQUIRE(config_manager.GetHost() == "127.0.0.1");
    REQUIRE(config_manager.GetPort() == 8080);

    // Teardown: 테스트 파일을 삭제합니다.
    std::remove(ConfigPath.c_str());
}
```

- **E2E 테스트 예시**: E2E 테스트는 전체 시스템의 동작을 검증합니다. 쉘
  스크립트를 사용하는 대신 C++ 테스트 케이스 내에서 실행 파일을 직접 호출할 수
  있습니다. 이 접근 방식은 모든 테스트 로직을 C++ 코드베이스 내에 유지하는
  장점이 있습니다. 다음은 `file_formatter` 명령줄 도구의 동작을 검증하는 C++ E2E
  테스트 예시입니다.

```cpp
// 파일 경로: tests/e2e/file_formatter_e2e_test.cpp
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <cstdlib> // For std::system
#include <cstdio>  // For std::remove

// 파일을 문자열로 읽는 헬퍼 함수
std::string ReadFile(const std::string& path) {
    std::ifstream file(path);
    if (!file) return "";
    return std::string((std::istreambuf_iterator<char>(file)), std::istreambuf_iterator<char>());
}

TEST_CASE("File formatter E2E test", "[e2e][formatter]") {
    // Arrange: 테스트를 위한 입력 및 예상 출력 파일을 준비합니다.
    const std::string InputFile = "test_input.txt";
    const std::string OutputFile = "test_output.txt";
    const std::string ExpectedFile = "expected_output.txt";

    // 테스트 입력 파일 생성
    std::ofstream(InputFile) << "line1\nline2\n";
    // 예상 출력 파일 생성
    std::ofstream(ExpectedFile) << "Formatted: line1\nFormatted: line2\n";

    // Act: file_formatter 도구를 실행합니다.
    const std::string Command = "./file_formatter --input " + InputFile + " --output " + OutputFile;
    const int ExitCode = std::system(Command.c_str());

    // Assert: 실행 결과와 출력 파일을 확인합니다.
    REQUIRE(ExitCode == 0);
    REQUIRE(ReadFile(OutputFile) == ReadFile(ExpectedFile));

    // Teardown: 테스트 파일을 삭제합니다.
    std::remove(InputFile.c_str());
    std::remove(OutputFile.c_str());
    std::remove(ExpectedFile.c_str());
}
```

## 5. 테스트 실행 방법

모든 명령어는 `build/` 디렉터리에서 실행해야 합니다.

| 카테고리               | 명령어                               | 설명                                                        |
| ---------------------- | ------------------------------------ | ----------------------------------------------------------- |
| **표준 워크플로우**    | `cmake --build .`                    | 빌드, 모든 테스트 실행, 커버리지 검증을 한 번에 수행합니다. |
| **모든 테스트 재실행** | `ctest`                              | 기존 빌드에서 모든 테스트를 실행합니다.                     |
| **그룹별 실행**        | `ctest -L unit`                      | `unit` 라벨이 있는 테스트만 실행합니다.                     |
| **개별 테스트 실행**   | `ctest -R my_feature`                | 이름이 정규식 `my_feature`와 일치하는 테스트를 실행합니다.  |
| **디버깅**             | `./tests/run_all_tests [my_feature]` | CTest를 우회하여 테스트 실행 파일을 직접 실행합니다.        |
