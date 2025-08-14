# Readable Programming C++ Development Guidelines

더 읽기 쉽고 유지보수 가능한 C++ 코드를 위한 종합 개발 가이드라인

![license](https://img.shields.io/badge/license-MIT-brightgreen)
![language](https://img.shields.io/badge/language-C++20-blue)

---

## 0. 개요

- **목적** C++ 프로젝트의 코드 품질, 일관성, 가독성을 향상시키기 위한 표준화된
  가이드라인 제공
- **범위** C++20 표준을 기반으로 한 코딩 스타일, 테스트, 문서화, 빌드 시스템
  가이드라인
- **대상** C++ 개발자, 팀 리더, 코드 리뷰어 및 프로젝트 기여자

---

## 1. 목차

1. [프로젝트 목표](#2-프로젝트-목표)
2. [문서 구조](#3-문서-구조)
3. [설정 및 사용법](#4-설정-및-사용법)
4. [기여 가이드](#5-기여-가이드)
5. [라이선스](#6-라이선스)

---

## 2. 프로젝트 목표

### 2.1 문제 정의

현대 C++ 개발에서 팀 간 코드 스타일 불일치, 문서화 부족, 테스트 전략의 부재로
인한 유지보수 비용 증가와 버그 발생률 상승 문제를 해결합니다.

### 2.2 성공 기준

- 코드 리뷰 시간 50% 단축
- 신규 개발자 온보딩 기간 30% 감소
- 코드 품질 지표 (가독성, 복잡도) 개선
- 팀 전체의 일관된 코딩 스타일 적용

### 2.3 접근 방법 및 방법론

Google C++ Style Guide를 기반으로 하되, 현대 C++20 표준을 적극 활용하고 실무에서
검증된 best practices를 통합한 실용적인 가이드라인을 제공합니다.

---

## 3. 문서 구조

### 3.1 가이드라인 체계

```text
readable-code-cpp-development-guidelines/
├── .github/
│   └── workflows/
│       └── markdown-lint.yml    # Markdown 검증 자동화
├── assets/                      # 빈 디렉토리
├── guidelines/                  # 언어별 상세 가이드라인
│   ├── cpp/                     # C++ 핵심 가이드라인
│   │   ├── coding_style.md      # 코딩 스타일 규칙
│   │   ├── formatting.md        # 네이밍 및 포맷팅
│   │   ├── structure.md         # 프로젝트 구조
│   │   ├── test.md              # 테스트 전략
│   │   ├── cmake/               # CMake 가이드라인
│   │   │   └── coding_styles.md
│   │   └── doxygen/             # Doxygen 문서화
│   │       ├── coding_styles.md
│   │       └── parameters.md
│   ├── markdown/                # Markdown 작성 규칙
│   │   ├── coding_styles.md
│   │   └── mermaid/
│   │       └── coding_styles.md
│   └── shell_script/            # Shell Script 가이드
│       └── coding_styles.md
├── principles/                  # 개발 원칙 및 철학
│   ├── core-philosophy/         # 핵심 개발 철학
│   │   ├── principles.md
│   │   ├── programming-essence.md
│   │   ├── roles-and-responsibilities.md
│   │   └── why-readable.md
│   ├── pipeline/                # 개발 파이프라인 표준
│   │   ├── continuous-improvement.md
│   │   ├── guides/              # 개발 프로세스 가이드
│   │   │   ├── abbreviation-management.md
│   │   │   ├── development-process.md
│   │   │   ├── language-core-guide.md
│   │   │   ├── llm-collaboration.md
│   │   │   ├── metrics-reference.md
│   │   │   ├── project-architecture.md
│   │   │   └── review-process.md
│   │   ├── overview.md
│   │   ├── redefine-roles.md
│   │   ├── standards/           # 개발 표준
│   │   │   ├── cicd-pipeline.md
│   │   │   ├── development-environment.md
│   │   │   ├── formatting-standard.md
│   │   │   ├── interface-documentation.md
│   │   │   ├── naming-convention.md
│   │   │   ├── static-analysis.md
│   │   │   ├── test-verification.md
│   │   │   └── version-control.md
│   │   └── why-documentation.md
│   ├── principles/              # 세부 개발 원칙
│   │   ├── human/               # 사람 중심 원칙
│   │   │   ├── clarity/         # 명확성 원칙
│   │   │   ├── maintainability/ # 유지보수성 원칙
│   │   │   ├── readability-first.md
│   │   │   ├── robustness/      # 견고성 원칙
│   │   │   └── simplicity/      # 단순성 원칙
│   │   └── machine/             # 기계 중심 원칙
│   │       ├── automate-formatting.md
│   │       ├── delegate-to-machines.md
│   │       ├── follow-global-standards.md
│   │       ├── follow-rules.md
│   │       ├── test-dynamically.md
│   │       ├── unify-environment.md
│   │       └── use-static-analysis.md
│   └── writing-guide.md
├── scripts/                     # 자동화 스크립트
│   ├── executables/
│   │   └── run_formatters.sh    # 포맷터 실행 스크립트
│   └── install/                 # 설치 스크립트
│       └── os/
│           ├── macos/
│           │   └── install_formatters.sh
│           └── ubuntu/
│               └── install_formatters.sh
├── seminar/                     # 빈 디렉토리
├── templates/                   # 재사용 가능한 템플릿
│   ├── README.md                # README 템플릿
│   ├── coding_style.md          # 코딩 스타일 템플릿
│   ├── design.md                # 설계 문서 템플릿
│   ├── formatting.md            # 포맷팅 템플릿
│   ├── principle.md             # 원칙 문서 템플릿
│   ├── structure.md             # 구조 문서 템플릿
│   └── test.md                  # 테스트 계획 템플릿
├── tree/                        # 빈 디렉토리
├── LICENSE
└── README.md
```

### 3.2 주요 구성 요소

| 구성 요소           | 설명                             | 문서 위치                             | 상태    |
| ------------------- | -------------------------------- | ------------------------------------- | ------- |
| **C++ 가이드라인**  |                                  |                                       |         |
| 코딩 스타일         | 핵심 코딩 규칙 및 best practices | `guidelines/cpp/coding_style.md`      | ✅ 완료 |
| 포맷팅 규칙         | 네이밍 컨벤션 및 코드 포맷팅     | `guidelines/cpp/formatting.md`        | ✅ 완료 |
| 프로젝트 구조       | 디렉토리 구조 및 파일 구성       | `guidelines/cpp/structure.md`         | ✅ 완료 |
| 테스트 가이드       | Catch2 기반 테스트 전략          | `guidelines/cpp/test.md`              | ✅ 완료 |
| CMake 가이드        | 현대적인 CMake 사용법            | `guidelines/cpp/cmake/`               | ✅ 완료 |
| Doxygen 문서화      | API 문서화 표준                  | `guidelines/cpp/doxygen/`             | ✅ 완료 |
| **개발 원칙**       |                                  |                                       |         |
| 핵심 철학           | 개발의 본질과 역할 정의          | `principles/core-philosophy/`         | ✅ 완료 |
| 개발 파이프라인     | 표준화된 개발 프로세스           | `principles/pipeline/`                | ✅ 완료 |
| 사람 중심 원칙      | 가독성, 유지보수성, 견고성       | `principles/principles/human/`        | ✅ 완료 |
| 기계 중심 원칙      | 자동화, 표준화, 테스트           | `principles/principles/machine/`      | ✅ 완료 |
| **기타 가이드라인** |                                  |                                       |         |
| Markdown 스타일     | Markdown 작성 규칙               | `guidelines/markdown/`                | ✅ 완료 |
| Shell Script        | Shell 스크립트 작성 규칙         | `guidelines/shell_script/`            | ✅ 완료 |
| **자동화 및 도구**  |                                  |                                       |         |
| CI/CD               | GitHub Actions 워크플로우        | `.github/workflows/markdown-lint.yml` | ✅ 완료 |
| 자동화 스크립트     | 포맷터 및 설치 스크립트          | `scripts/`                            | ✅ 완료 |

---

## 4. 설정 및 사용법

### 4.1 빠른 시작

```bash
# 1) 저장소 복제
git clone https://github.com/your-org/readable-programming-cpp-development-guidelines.git
cd readable-programming-cpp-development-guidelines

# 2) 가이드라인 문서 확인
cat guidelines/cpp/coding_style.md
```

### 4.2 프로젝트에 적용하기

#### 자동 설치 스크립트

```bash
# macOS
./scripts/install/os/macos/install_formatters.sh

# Ubuntu
./scripts/install/os/ubuntu/install_formatters.sh
```

#### 포맷터 실행

```bash
# 포맷터 실행 스크립트
./scripts/executables/run_formatters.sh
```

#### 개발 원칙 적용

```bash
# 핵심 개발 철학 확인
cat principles/core-philosophy/principles.md

# 개발 프로세스 가이드 확인
cat principles/pipeline/guides/development-process.md

# 사람 중심 원칙 확인
ls principles/principles/human/
```

#### GitHub Actions CI/CD

```bash
# Markdown 린팅 워크플로우 복사
cp .github/workflows/markdown-lint.yml your-project/.github/workflows/
```

### 4.3 템플릿 활용

```bash
# 새 프로젝트 구조 생성
cp templates/structure.md your-project/docs/

# 코딩 스타일 문서 커스터마이징
cp templates/coding_style.md your-project/docs/

# README 템플릿 사용
cp templates/README.md your-project/
```

### 4.4 지원 도구 및 플랫폼

- **컴파일러**: GCC 11+, Clang 14+, MSVC 2019+
- **빌드 시스템**: CMake 3.20+
- **테스트 프레임워크**: Catch2 v3
- **문서화**: Doxygen 1.9+
- **포맷터**: Clang-Format 14+
- **정적 분석**: Clang-Tidy 14+
- **CI/CD**: GitHub Actions

---

## 5. 기여 가이드

### 5.1 기여 방법

1. 이 저장소를 Fork합니다
2. 기능 브랜치를 생성합니다 (`git checkout -b feature/amazing-guideline`)
3. 변경사항을 커밋합니다 (`git commit -m 'Add: 새로운 가이드라인 추가'`)
4. 브랜치에 Push합니다 (`git push origin feature/amazing-guideline`)
5. Pull Request를 생성합니다

### 5.2 문서 작성 규칙

- 모든 가이드라인은 명확한 예제 포함
- GOOD/BAD 코드 예제로 설명
- 마크다운 포맷팅 규칙 준수

---

## 6. 라이선스

HolyGround © 2025 @movingChurch

이 프로젝트는 HolyGround 라이선스 하에 배포됩니다.

- **비상업적 사용**: MIT 라이선스 조건 적용 (자유로운 사용, 수정, 배포 가능)
- **상업적 사용**: 별도 라이선스 조건 적용 (자세한 내용은 LICENSE 파일 참조)

---

## 📚 추가 리소스

### 참고 문서

- [C++ Core Guidelines](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines)
- [Google C++ Style Guide](https://google.github.io/styleguide/cppguide.html)
- [Modern CMake](https://cliutils.gitlab.io/modern-cmake/)
- [Catch2 Documentation](https://github.com/catchorg/Catch2)
- [Doxygen Manual](https://www.doxygen.nl/manual/)

### 관련 도구

- [Clang-Format](https://clang.llvm.org/docs/ClangFormat.html)
- [Clang-Tidy](https://clang.llvm.org/extra/clang-tidy/)
- [CMake](https://cmake.org/documentation/)
- [GitHub Actions](https://docs.github.com/en/actions)

**문의사항이나 제안사항이 있으시면 Issues를 통해 알려주세요!**
