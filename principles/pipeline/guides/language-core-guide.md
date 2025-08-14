# 언어별 코어 가이드

## 정의

프로그래밍 언어의 핵심 기능과 관용구를 정리하여 팀 전체가 일관된 스타일로
효과적인 코드를 작성하도록 하는 지침서입니다.

## 이유

- 같은 언어도 사용법은 천차만별
- 언어의 강점을 살리지 못하면 생산성 저하
- 일관된 패턴으로 코드 리뷰 효율 향상
- AI 도구가 언어별 특성을 정확히 활용

## 왜 필요한가?

### 언어 철학의 이해

- **문제**: C++ 코드를 Python처럼, Python을 Java처럼 작성
- **결과**: 비효율적이고 읽기 어려운 코드
- **해결**: 각 언어의 철학과 관용구 숙지

### 버전별 차이 관리

- **문제**: C++11과 C++20의 기능 차이로 인한 혼란
- **결과**: 구식 패턴과 신식 패턴의 혼재
- **해결**: 프로젝트별 표준 버전과 허용 기능 명시

### 성능과 가독성의 균형

- **문제**: 과도한 최적화로 읽기 어려운 코드
- **결과**: 유지보수 비용 폭증
- **해결**: 명확한 최적화 가이드라인

## 무엇을 정의하는가?

### 언어별 가이드 구조

```mermaid
graph TB
    subgraph "C++ 코어 가이드"
        A[메모리 관리]
        B[현대적 기능]
        C[성능 패턴]
        D[안전성 규칙]
    end

    subgraph "핵심 내용"
        A --> A1[RAII 원칙]
        A --> A2[스마트 포인터]
        A --> A3[메모리 순서]

        B --> B1[auto/decltype]
        B --> B2[람다와 알고리즘]
        B --> B3[구조적 바인딩]

        C --> C1[이동 의미론]
        C --> C2[템플릿 최적화]
        C --> C3[constexpr]

        D --> D1[타입 안전성]
        D --> D2[예외 안전성]
        D --> D3[스레드 안전성]
    end

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style B fill:#bfb,stroke:#333,stroke-width:2px
    style C fill:#fbf,stroke:#333,stroke-width:2px
    style D fill:#fbb,stroke:#333,stroke-width:2px
```

### 핵심 원칙 체크리스트

| 원칙                      | 설명                    | 우선순위 |
| ------------------------- | ----------------------- | -------- |
| **RAII**                  | 리소스 획득은 초기화    | 🔴 필수  |
| **Zero-cost abstraction** | 추상화는 성능 비용 없이 | 🔴 필수  |
| **Type safety**           | 컴파일 타임 검증 최대화 | 🔴 필수  |
| **Value semantics**       | 값 의미론 우선          | 🟡 권장  |
| **Composition**           | 상속보다 조합           | 🟡 권장  |

## 어떻게 적용하는가?

### 프로젝트별 언어 표준 설정

```mermaid
flowchart LR
    A[프로젝트 시작] --> B{언어 버전}
    B --> C[최소 요구사항]
    B --> D[권장 버전]
    B --> E[금지 기능]

    C --> F[CMake 설정]
    D --> F
    E --> F

    F --> G[컴파일러 플래그]
    G --> H[CI 검증]

    H --> I[팀 교육]
    I --> J[코드 리뷰]

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style F fill:#bfb,stroke:#333,stroke-width:2px
    style J fill:#fbf,stroke:#333,stroke-width:2px
```

### 가이드 문서 구조

```bash
프로젝트/
├── 📁 docs/language-guide/
│   ├── 📋 cpp-core-guide.md      # C++ 핵심 가이드
│   ├── 📋 python-guide.md        # Python 가이드
│   └── 📋 cmake-guide.md         # CMake 가이드
├── 📁 examples/
│   ├── 📁 good/                  # 좋은 예시
│   │   └── 📄 memory_management.cpp
│   └── 📁 bad/                   # 나쁜 예시
│       └── 📄 memory_leaks.cpp
└── 📋 .clang-tidy                # 언어 규칙 자동화
```

### C++ 현대적 기능 활용

#### 스마트 포인터 사용 원칙

- **목적**: 자동 메모리 관리
- **방법**: 소유권 명확화
- **주의사항**: 순환 참조 방지
- **체크리스트**:
  - [ ] unique_ptr 우선 사용
  - [ ] shared_ptr는 공유 필요시만
  - [ ] weak_ptr로 순환 참조 방지
  - [ ] make_unique/make_shared 사용

#### 이동 의미론 활용

- **목적**: 불필요한 복사 방지
- **방법**: move semantics 구현
- **주의사항**: moved-from 상태 정의
- **체크리스트**:
  - [ ] 이동 생성자/대입 연산자
  - [ ] noexcept 명시
  - [ ] std::move 적절히 사용
  - [ ] RVO/NRVO 활용

### 성능 최적화 가이드

#### 컴파일 타임 최적화

- **목적**: 런타임 오버헤드 제거
- **방법**: 템플릿과 constexpr 활용
- **주의사항**: 컴파일 시간 증가
- **체크리스트**:
  - [ ] constexpr 함수 활용
  - [ ] 템플릿 메타프로그래밍
  - [ ] SFINAE → concepts 전환
  - [ ] 컴파일 시간 측정

### 안전성 규칙

#### 타입 안전성

- **목적**: 런타임 오류 방지
- **방법**: 강타입 사용
- **주의사항**: 과도한 캐스팅 금지
- **체크리스트**:
  - [ ] enum class 사용
  - [ ] explicit 생성자
  - [ ] static_cast 우선
  - [ ] reinterpret_cast 최소화

## 체크리스트

### 🎯 가이드 수립

- [ ] 프로젝트 언어 버전 결정
- [ ] 핵심 기능 목록 작성
- [ ] 금지 패턴 정의
- [ ] 성능 vs 가독성 기준

### 📚 문서화

- [ ] 언어별 가이드 작성
- [ ] 예제 코드 준비
- [ ] 안티패턴 수집
- [ ] FAQ 섹션 구성

### ✅ 적용 및 검증

- [ ] 코드 리뷰 체크리스트
- [ ] 정적 분석 규칙 설정
- [ ] 팀 교육 실시
- [ ] 피드백 수집

### 📈 지속적 개선

- [ ] 새 언어 기능 평가
- [ ] 가이드 정기 업데이트
- [ ] 성능 벤치마크
- [ ] 모범 사례 공유

## 효과

- **코드 일관성**: 90% 향상
- **리뷰 시간**: 40% 단축
- **성능 문제**: 60% 감소
- **버그 발생률**: 50% 감소

## 핵심 메시지

> **"언어를 언어답게 사용하라. C++를 C처럼 쓰지 말고, Python을 Java처럼 쓰지
> 마라."**

각 언어는 고유한 철학과 강점이 있습니다. 언어의 특성을 이해하고 활용할 때 진정한
생산성이 나옵니다. 모던한 기능을 두려워하지 말되, 팀이 함께 성장하세요.

## 🔗 관련 원칙

### 기계의 책임

- [글로벌 표준을 따르라](../../core-philosophy/principles/machine/follow-global-standards.md) -
  언어별 표준 준수
- [규칙을 준수하라](../../core-philosophy/principles/machine/follow-rules.md) -
  일관된 코딩 규칙
- [포매팅을 자동화하라](../../core-philosophy/principles/machine/automate-formatting.md) -
  스타일 자동화
- [정적 검증을 활용하라](../../core-philosophy/principles/machine/use-static-analysis.md) -
  컴파일 타임 검증

### 사람의 책임

#### 명확성

- [의도를 드러내는 이름을 사용하라](../../core-philosophy/principles/human/clarity/use-intention-revealing-names.md) -
  명확한 네이밍
- [코드로 설명하라](../../core-philosophy/principles/human/clarity/explain-with-code.md) -
  자체 문서화 코드
- [일관된 용어를 사용하라](../../core-philosophy/principles/human/clarity/use-consistent-terms.md) -
  용어 일관성

#### 단순성

- [필요한 것만 만들어라](../../core-philosophy/principles/human/simplicity/build-only-what-needed.md) -
  YAGNI 원칙
- [가능한 작게 만들어라](../../core-philosophy/principles/human/simplicity/make-it-small.md) -
  간결한 구현
- [필요한 것만 최적화하라](../../core-philosophy/principles/human/simplicity/optimize-only-what-needed.md) -
  적절한 최적화

#### 견고성

- [인터페이스를 먼저 설계하라](../../core-philosophy/principles/human/robustness/design-interface-first.md) -
  계약 우선
- [암시적 타입 변환을 피하라](../../core-philosophy/principles/human/robustness/avoid-implicit-conversions.md) -
  타입 안전성
- [불변성을 선호하라](../../core-philosophy/principles/human/robustness/prefer-immutability.md) -
  안전한 코드

#### 유지보수성

- [예상 가능한 곳에 배치하라](../../core-philosophy/principles/human/maintainability/place-predictably.md) -
  관용구 준수
- [지속적으로 개선하라](../../core-philosophy/principles/human/maintainability/improve-continuously.md) -
  언어 기능 업데이트
