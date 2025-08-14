# 네이밍 컨벤션

## 정의

코드의 모든 식별자(변수, 함수, 클래스 등)에 일관되고 의미 있는 이름을 부여하는
글로벌 표준입니다.

## 이유

- 코드를 읽는 시간이 쓰는 시간의 10배 이상
- 좋은 이름은 주석을 불필요하게 만듦
- 일관된 규칙은 인지 부하를 획기적으로 감소
- 글로벌 표준을 따르면 누구나 즉시 이해 가능

## 왜 필요한가?

### 암호 같은 코드의 고통

- **문제**: `pt`, `tmp`, `data2` 같은 의미 없는 이름
- **결과**: "이게 뭐하는 변수지?" 끊임없는 코드 추적
- **해결**: 의도가 명확한 이름으로 즉각적 이해 가능

### 스타일 전쟁의 종결

- **문제**: 개발자마다 선호하는 스타일 강요
- **결과**: 코드 리뷰가 스타일 논쟁으로 변질
- **해결**: Google C++ Style Guide - 수천 명이 검증한 표준

### 협업의 언어 통일

- **문제**: 같은 개념을 다른 이름으로 표현
- **결과**: 의사소통 비용 증가, 버그 발생
- **해결**: 일관된 용어 사전과 명명 규칙

## 무엇을 정의하는가?

### 명명 기법 종류

```mermaid
graph TB
    subgraph "명명 기법"
        A[snake_case<br/>sensor_data]
        B[camelCase<br/>sensorData]
        C[PascalCase<br/>SensorData]
        D[UPPER_SNAKE_CASE<br/>SENSOR_DATA]
        E[kebab-case<br/>sensor-data.cpp]
    end

    subgraph "Google C++ 표준"
        A --> A1[변수명<br/>point_cloud_]
        C --> C1[클래스/함수<br/>ProcessData]
        C --> C2[상수<br/>kMaxBuffer]
        D --> D1[매크로<br/>SLAM_ASSERT]
        E --> E1[파일명<br/>point_cloud.cc]
    end

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style B fill:#fbb,stroke:#333,stroke-width:2px,stroke-dasharray: 5 5
    style C fill:#bfb,stroke:#333,stroke-width:2px
    style D fill:#ffb,stroke:#333,stroke-width:2px
    style E fill:#fbf,stroke:#333,stroke-width:2px
```

### Google C++ Style Guide 핵심 규칙

| 구분              | 규칙             | 예시                   | 설명               |
| ----------------- | ---------------- | ---------------------- | ------------------ |
| **클래스/구조체** | PascalCase       | `PointCloudProcessor`  | 명사 또는 명사구   |
| **함수/메서드**   | PascalCase       | `CalculateTransform()` | 동사로 시작        |
| **변수**          | snake_case       | `sensor_data`          | 의미가 명확한 명사 |
| **멤버 변수**     | snake*case +*    | `point_count_`         | 끝에 언더스코어    |
| **상수**          | k + PascalCase   | `kMaxRangeMeters`      | k 접두사           |
| **매크로**        | UPPER_SNAKE_CASE | `SLAM_ASSERT()`        | 대문자             |
| **네임스페이스**  | snake_case       | `slam_core`            | 소문자             |
| **파일명**        | snake_case.cc    | `point_cloud.cc`       | .cc 확장자         |

## 어떻게 적용하는가?

### 의미 있는 이름 만들기

```mermaid
flowchart LR
    A[나쁜 이름] --> B{개선 과정}
    B --> C[의도 파악]
    B --> D[명확한 단어]
    B --> E[일관된 용어]

    C --> F[좋은 이름]
    D --> F
    E --> F

    G[pt] --> B
    H[tmp_val] --> B
    I[data2] --> B

    B --> J[point_cloud]
    B --> K[transformation_matrix]
    B --> L[sensor_data]

    style A fill:#fbb,stroke:#333,stroke-width:2px
    style F fill:#bfb,stroke:#333,stroke-width:2px
```

### 이름 짓기 체크리스트

#### 변수명

- [ ] 역할이 명확히 드러나는가?
- [ ] 타입을 암시하는가?
- [ ] 스코프에 적절한 길이인가?
- [ ] 약어는 등록되어 있는가?

#### 함수명

- [ ] 동작을 설명하는 동사로 시작하는가?
- [ ] 반환값을 예측할 수 있는가?
- [ ] 부작용이 이름에 드러나는가?
- [ ] Get/Set/Is/Has 등 표준 접두사를 사용하는가?

#### 클래스명

- [ ] 명사 또는 명사구인가?
- [ ] 단일 책임이 드러나는가?
- [ ] 추상 개념을 구체적으로 표현하는가?
- [ ] 상속 관계가 이름에 반영되는가?

### 도구를 통한 자동화

#### clang-tidy 설정 구조

```bash
프로젝트/
├── 📁 .clang-tidy              # 네이밍 규칙 정의
├── 📁 scripts/
│   ├── 🔧 check_naming.sh      # 네이밍 검사 스크립트
│   └── 🔧 fix_naming.sh        # 자동 수정 스크립트
├── 📁 docs/
│   ├── 📋 naming_guide.md      # 팀 네이밍 가이드
│   └── 📋 abbreviations.md     # 승인된 약어 목록
└── 📁 hooks/
    └── 🔧 pre-commit           # 커밋 전 자동 검사
```

#### 네이밍 규칙 적용 단계

1. **정의**: .clang-tidy에 규칙 설정
2. **검사**: pre-commit hook으로 자동 검증
3. **수정**: clang-tidy --fix로 자동 수정
4. **리뷰**: 수동 검토가 필요한 부분 확인

### 약어 관리 체계

#### 약어 사용 원칙

- **일반 약어**: HTTP, XML, JSON 등 널리 알려진 것만
- **도메인 약어**: 팀 합의 후 문서에 등록
- **일관성**: 한 프로젝트에서 혼용 금지
- **체크리스트**:
  - [ ] abbreviations.md에 등록되었는가?
  - [ ] 팀 전체가 의미를 아는가?
  - [ ] 더 명확한 전체 이름이 있는가?
  - [ ] 일관되게 사용되는가?

## 체크리스트

### 🎯 도입 준비

- [ ] Google C++ Style Guide 숙지
- [ ] 프로젝트별 예외 사항 정의
- [ ] 약어 사전 초안 작성
- [ ] 도구 설정 파일 준비

### 🔧 환경 구축

- [ ] clang-tidy 설정 파일 작성
- [ ] pre-commit hook 설치
- [ ] IDE 플러그인 설정
- [ ] CI 파이프라인 통합

### ✅ 적용 및 검증

- [ ] 기존 코드 네이밍 분석
- [ ] 점진적 마이그레이션 계획
- [ ] 자동 수정 도구 테스트
- [ ] 팀 교육 및 합의

### 📈 지속적 개선

- [ ] 네이밍 위반 통계 수집
- [ ] 자주 틀리는 패턴 분석
- [ ] 가이드 문서 업데이트
- [ ] 도구 설정 최적화

## 효과

- **코드 리뷰 시간**: 50% 감소
- **"이게 뭐하는 변수?" 질문**: 95% 감소
- **신규 개발자 코드 이해 시간**: 70% 단축
- **네이밍 관련 버그**: 사실상 제거

## 핵심 메시지

> **"규칙은 기호가 아니다. Google C++ Style Guide는 수천 명의 개발자가 검증한
> 글로벌 표준이다."**

우리만의 특별한 규칙을 만들지 마세요. 전 세계 개발자가 이미 익숙한 표준을
따르세요. 좋은 이름은 최고의 문서입니다.

## 🔗 관련 원칙

### 기계의 책임

- [글로벌 표준을 따르라](../../principles/machine/follow-global-standards.md) -
  Google C++ Style Guide 채택
- [규칙을 준수하라](../../principles/machine/follow-rules.md) - 일관된 네이밍
  규칙 적용
- [기계가 할 수 있는 일은 기계에게 맡겨라](../../principles/machine/delegate-to-machines.md) -
  clang-tidy를 통한 자동 검증

### 사람의 책임

- [의도를 드러내는 이름을 사용하라](../../principles/human/clarity/use-intention-revealing-names.md) -
  네이밍 컨벤션의 핵심 원칙
- [일관된 용어를 사용하라](../../principles/human/clarity/use-consistent-terms.md) -
  프로젝트 전체의 용어 통일
- [명시적으로 표현하라](../../principles/human/clarity/be-explicit.md) -
  암시적이지 않은 명확한 이름
- [코드로 설명하라](../../principles/human/clarity/explain-with-code.md) - 좋은
  이름이 주석을 대체
- [가독성을 최우선으로 하라](../../principles/human/readability-first.md) -
  네이밍의 궁극적 목표
