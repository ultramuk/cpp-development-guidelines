# Readable Programming C++ Guidelines

> 🎯 **세미나 & 학습 가이드** - 이 문서를 따라가며 C++ 개발 표준을 체계적으로
> 학습하세요

## 📖 학습 로드맵

### Part 1: 철학과 원칙 이해

### "왜 읽기 쉬운 코드가 중요한가?"

1. **핵심 철학** ⭐ **시작점**
   - [읽기 쉬운 코드 작성법](./contents/core-philosophy/why-readable.md) - 왜
     필요한가?
   - [프로그래밍의 본질](./contents/core-philosophy/programming-essence.md) -
     코드의 진정한 의미
   - [개발 원칙](./contents/core-philosophy/principles.md) - 핵심 가치

2. **역할과 책임**
   - [역할과 책임](./contents/core-philosophy/roles-and-responsibilities.md) -
     개발자의 역할

### Part 2: 실무 가이드라인 적용

### "실제로 어떻게 코드를 작성할 것인가?"

1. **필수 가이드라인** ⭐ **핵심**
   - [C++ 코딩 스타일](./guidelines/cpp/coding_style.md) - 기본 규칙
   - [C++ 포맷팅](./guidelines/cpp/formatting.md) - 자동 포맷팅
   - [프로젝트 구조](./guidelines/cpp/structure.md) - 디렉토리 설계

2. **심화 가이드라인**
   - [테스트 가이드](./guidelines/cpp/test.md) - 테스트 전략
   - [CMake 가이드](./guidelines/cpp/cmake/coding_styles.md) - 빌드 시스템
   - [Doxygen 스타일](./guidelines/cpp/doxygen/coding_styles.md) - API 문서

### Part 3: 자동화 도구 체험

### "기계가 할 수 있는 일은 기계에게"

```bash
# 1. 도구 설치 (macOS/Ubuntu)
./scripts/install/os/macos/install_formatters.sh
./scripts/install/os/ubuntu/install_formatters.sh

# 2. 마크다운 포맷팅 실행
./scripts/executables/run_formatters.sh
```

### Part 4: 시스템 구축

### "팀 차원에서 어떻게 도입할 것인가?"

1. **개발 파이프라인**
   - [파이프라인 개요](./contents/pipeline/overview.md) - 전체 시스템
   - [지속적 개선](./contents/pipeline/continuous-improvement.md) - 개선 방법론
   - [역할 재정의](./contents/pipeline/redefine-roles.md) - 조직 변화

2. **표준과 가이드**
   - [표준 및 가이드](./contents/pipeline/standards/) - 기술 표준
   - [실무 가이드](./contents/pipeline/guides/) - 실전 적용

### Part 5: 실습 및 적용

### "직접 해보기"

1. **템플릿 활용**
   - [README 템플릿](./templates/README.md) - 프로젝트 문서화
   - [코딩 스타일 템플릿](./templates/coding_style.md) - 팀 규칙 정의
   - [전체 템플릿 시스템](./templates/) - 표준화 도구

2. **실습 프로젝트**

```bash
# 샘플 C++ 파일 생성 및 가이드라인 적용
cat > example.cpp << 'EOF'
#include<iostream>
#include<vector>
using namespace std;
class myClass{
public:
int getValue(){return value_;}
private:
int value_;
};
EOF

# 가이드라인 적용 전후 비교
cp example.cpp example_before.cpp
clang-format -i example.cpp
diff example_before.cpp example.cpp
```

---

## 🚀 빠른 시작

### 1단계: 핵심 이해

- [읽기 쉬운 코드 작성법](./contents/core-philosophy/why-readable.md) ← **여기서
  시작**
- [개발 원칙](./contents/core-philosophy/principles.md) ← **철학 이해**

### 2단계: 실무 적용

- [C++ 코딩 스타일](./guidelines/cpp/coding_style.md) ← **실제 규칙**
- [프로젝트 구조](./guidelines/cpp/structure.md) ← **구조화**

### 3단계: 도구 활용

```bash
./scripts/install/os/macos/install_formatters.sh
./scripts/executables/run_formatters.sh
```

---

## 📚 심화 학습 경로

### 초급: 기본 개념 정립

1. [프로그래밍의 본질](./contents/core-philosophy/programming-essence.md)
2. [읽기 쉬운 코드 작성법](./contents/core-philosophy/why-readable.md)
3. [C++ 코딩 스타일](./guidelines/cpp/coding_style.md)
4. 자동화 도구 체험

### 중급: 시스템 이해

1. [개발 원칙](./contents/core-philosophy/principles.md) 전체 숙지
2. 모든 가이드라인 문서 정독
3. [파이프라인 개요](./contents/pipeline/overview.md) 이해
4. 템플릿 시스템 활용

### 고급: 팀 도입 및 확산

1. [역할 재정의](./contents/pipeline/redefine-roles.md) 조직 관점
2. [지속적 개선](./contents/pipeline/continuous-improvement.md) 방법론
3. 표준 및 가이드 커스터마이징
4. 실제 프로젝트 적용

---

## 📁 전체 문서 참조 (알파벳 순)

### 🧠 핵심 철학 (Core Philosophy)

- [개발 원칙](./contents/core-philosophy/principles.md) ⭐ **필수**
- [읽기 쉬운 코드 작성법](./contents/core-philosophy/why-readable.md) ⭐
  **필수**
- [프로그래밍의 본질](./contents/core-philosophy/programming-essence.md)
- [역할과 책임](./contents/core-philosophy/roles-and-responsibilities.md)

### 📋 가이드라인 (Guidelines)

- [C++ 코딩 스타일](./guidelines/cpp/coding_style.md) ⭐ **필수**
- [C++ 포맷팅](./guidelines/cpp/formatting.md) ⭐ **필수**
- [프로젝트 구조](./guidelines/cpp/structure.md) ⭐ **필수**
- [테스트 가이드](./guidelines/cpp/test.md)
- [CMake](./guidelines/cpp/cmake/coding_styles.md)
- [Doxygen](./guidelines/cpp/doxygen/coding_styles.md)
- [마크다운](./guidelines/markdown/coding_styles.md)
- [Shell Script](./guidelines/shell_script/coding_styles.md)

### 🔧 자동화 스크립트

- [macOS 설치](./scripts/install/os/macos/install_formatters.sh) - 마크다운 린터
  설치
- [Ubuntu 설치](./scripts/install/os/ubuntu/install_formatters.sh) - 마크다운
  린터 설치
- [포맷터 실행](./scripts/executables/run_formatters.sh) - 마크다운 린터 실행

### 📝 템플릿 시스템

- [README 템플릿](./templates/README.md)
- [코딩 스타일 템플릿](./templates/coding_style.md)
- [디자인 문서 템플릿](./templates/design.md)
- [포맷팅 템플릿](./templates/formatting.md)
- [원칙 문서 템플릿](./templates/principle.md)
- [구조 템플릿](./templates/structure.md)
- [테스트 계획 템플릿](./templates/test.md)

### ⚙️ 개발 파이프라인

- [파이프라인 개요](./contents/pipeline/overview.md)
- [지속적 개선](./contents/pipeline/continuous-improvement.md)
- [역할 재정의](./contents/pipeline/redefine-roles.md)
- [표준 및 가이드](./contents/pipeline/standards/)
- [실무 가이드](./contents/pipeline/guides/)

---

## 📋 Fruit

**만들게 되는 것:**

- 팀에서 바로 쓸 수 있는 코딩 가이드라인 문서
- 리팩토링된 실제 코드 (Before/After)

## 🎯 과제 진행 방법

### 1단계: 프로젝트 내용 정독 및 이해

- 이 프로젝트의 모든 가이드라인 문서를 꼼꼼히 읽기
- [읽기 쉬운 코드 작성법](./contents/core-philosophy/why-readable.md)부터 시작
- [개발 원칙](./contents/core-philosophy/principles.md),
  [C++ 코딩 스타일](./guidelines/cpp/coding_style.md) 등 전체 체계 파악
- 자동화 도구들의 작동 방식 이해

### 2단계: 나만의 가이드라인 구축

- [템플릿 시스템](./templates/) 활용하여 개인/팀 상황에 맞는 가이드라인 문서
  작성
- [코딩 스타일 템플릿](./templates/coding_style.md)을 복사하여 커스터마이징
- 프로젝트 특성에 맞는 규칙 정의 (예: 게임 개발, 임베디드, 웹 백엔드 등)
- 팀 워크플로우에 맞는 자동화 도구 설정

### 3단계: 실제 코드 적용 및 리팩토링

**코드 소스 선택:**

- 자신이 작성한 기존 C++ 코드 활용
- 또는 적합한 오픈소스 프로젝트에서 코드 선택 (GitHub, GitLab 등)

**리팩토링 과정:**

1. **Before 코드** 준비 - 가이드라인 적용 전 원본 코드
2. **가이드라인 적용** - 2단계에서 만든 규칙에 따라 리팩토링
3. **After 코드** 완성 - 개선된 최종 코드
4. **변화 문서화** - 무엇이 어떻게 개선되었는지 상세히 기록

---
