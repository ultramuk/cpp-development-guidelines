# LLM 협업

## 정의

개발자와 LLM(Large Language Model)이 각자의 강점을 살려 효율적으로 협업하는
체계적인 작업 방식입니다.

## 이유

- LLM은 강력하지만 완벽하지 않음
- 올바른 활용법을 모르면 오히려 생산성 저하
- 보안과 품질을 지키면서 효율성 극대화 필요
- 인간의 창의성과 AI의 생산성을 결합

## 왜 필요한가?

### LLM 오남용의 문제

- **문제**: "AI가 다 해주겠지" 맹목적 의존
- **결과**: 잘못된 코드, 보안 취약점, 기술 부채
- **해결**: 명확한 역할 분담과 검증 프로세스

### 생산성 격차의 해결

- **문제**: LLM 활용 능력에 따른 10배 생산성 차이
- **결과**: 팀 내 불균형과 품질 편차
- **해결**: 체계적인 협업 가이드라인

### 도메인 지식의 활용

- **문제**: 시스템 프로그래밍의 성능 요구사항
- **결과**: 일반적인 코드 생성으로는 최적화 부족
- **해결**: 도메인 특화 제약조건과 컨텍스트 명시

## 무엇을 정의하는가?

### LLM 협업 영역

```mermaid
graph TB
    subgraph "LLM이 잘하는 일"
        A[보일러플레이트<br/>인터페이스 구현]
        B[문서 작성<br/>API Documentation]
        C[데이터 변환<br/>형식/프로토콜]
        D[테스트 생성<br/>단위/통합]
    end

    subgraph "인간이 해야 하는 일"
        E[알고리즘 설계<br/>Core Logic]
        F[최적화 전략<br/>Performance]
        G[품질 검증<br/>Validation]
        H[시스템 설계<br/>Architecture]
    end

    subgraph "협업 방식"
        A --> I[구현 초안]
        B --> J[자동 문서화]
        C --> K[변환 로직]
        D --> L[테스트 케이스]

        I --> G
        J --> G
        K --> G
        L --> H
    end

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style E fill:#bfb,stroke:#333,stroke-width:2px
    style G fill:#fbf,stroke:#333,stroke-width:2px
```

### 도구 선택 기준

| 용도              | GitHub Copilot | Claude/ChatGPT | Cursor AI    | 선택 기준     |
| ----------------- | -------------- | -------------- | ------------ | ------------- |
| **알고리즘 구현** | ✅ 자동완성    | ✅ 설계 지원   | ✅ 통합 환경 | 복잡도 수준   |
| **최적화 코드**   | ⚠️ 기본 수준   | ✅ 분석 가능   | ✅ 컨텍스트  | 성능 요구사항 |
| **테스트 작성**   | ✅ 빠른 생성   | ✅ 엣지케이스  | ✅ 자동 실행 | 커버리지 목표 |
| **문서화**        | ⚠️ 인라인      | ✅ 구조화      | ✅ 동기화    | 문서 깊이     |

## 어떻게 적용하는가?

### 가이드라인 문서 활용

#### LLM에 가이드 제공

- **목적**: 올바른 판단 기준 제공
- **방법**: 프롬프트에 가이드 문서 포함
- **주의사항**: Standards는 자동화 도구가 검증
- **체크리스트**:
  - [ ] Guides 문서 중심으로 참조
  - [ ] 작업별 관련 가이드 선택
  - [ ] 핵심 원칙과 철학 포함
  - [ ] 구체적 예시 요청

#### 문서 역할 구분

```mermaid
flowchart TB
    A[개발 작업] --> B{문서 활용}

    B --> C[Guides<br/>LLM이 참조]
    C --> C1[언어별 코어 가이드]
    C --> C2[프로젝트 아키텍처]
    C --> C3[메트릭 레퍼런스]
    C --> C4[개발 프로세스]

    B --> D[Standards<br/>자동화 도구가 검증]
    D --> D1[포맷팅 → clang-format]
    D --> D2[네이밍 → clang-tidy]
    D --> D3[테스트 → CI/CD]

    C --> E[LLM 코드 생성]
    E --> F[개발자 검토]
    F --> G[자동화 검증]
    D --> G

    G --> H[최종 코드]

    style C fill:#bbf,stroke:#333,stroke-width:2px
    style D fill:#fbb,stroke:#333,stroke-width:2px
    style H fill:#bfb,stroke:#333,stroke-width:2px
```

### 효과적인 프롬프트 작성

#### 컨텍스트 제공

- **목적**: LLM의 정확한 이해
- **방법**: 구체적인 배경 정보 포함
- **주의사항**: 민감 정보 제외
- **체크리스트**:
  - [ ] 프로젝트 기술 스택 명시
  - [ ] 기준 문서 링크/내용 포함
  - [ ] 제약 조건 명확히
  - [ ] 원하는 결과 구체화

#### 프롬프트 예시

```markdown
# 좋은 프롬프트 예시

프로젝트 컨텍스트:

- C++ 실시간 시스템
- Google C++ Style Guide 준수

참조 가이드 (Guides - LLM이 따라야 할 지침):

- language-core-guide.md: RAII 원칙, 스마트 포인터 사용
- metrics-reference.md: SI 단위계 사용, 명확한 단위 표기
- project-architecture.md: 모듈식 설계, 인터페이스 분리
- development-process.md: TDD 방식으로 테스트 먼저 작성

요청사항: 센서 데이터 처리를 위한 필터 클래스를 작성해주세요.

- 입력: 원시 센서 데이터 스트림
- 출력: 필터링된 데이터
- 필터: 범위 기반 필터링
- 테스트 코드도 함께 작성

참고: 코드 스타일과 네이밍은 자동화 도구가 검증하므로 아키텍처와 로직에
집중해주세요.
```

#### 단계별 요청

- **목적**: 복잡한 작업의 정확도 향상
- **방법**: 큰 작업을 작은 단위로 분할
- **주의사항**: 각 단계 검증 필수
- **체크리스트**:
  - [ ] 하나의 작업만 요청
  - [ ] 명확한 입출력 정의
  - [ ] 중간 결과 확인
  - [ ] 점진적 개선

### TDD with LLM

```mermaid
sequenceDiagram
    participant D as Developer
    participant L as LLM
    participant T as Test Suite

    Note over D: 1. 요구사항 분석
    D->>D: 테스트 케이스 설계

    Note over D,L: 2. 테스트 작성
    D->>L: "이런 동작을 검증하는 테스트 작성해줘"
    L->>D: 테스트 코드 제안
    D->>D: 검토 및 수정

    Note over D,T: 3. Red Phase
    D->>T: 테스트 실행
    T->>D: ❌ 실패 (예상대로)

    Note over D,L: 4. Green Phase
    D->>L: "이 테스트를 통과하는 구현 작성해줘"
    L->>D: 구현 코드 제안
    D->>D: 핵심 로직 검증
    D->>T: 테스트 실행
    T->>D: ✅ 성공

    Note over D,L: 5. Refactor Phase
    D->>L: "이 코드를 개선해줘"
    L->>D: 리팩토링 제안
    D->>D: 최종 검토
```

### 코드 리뷰 with LLM

#### 1차 필터링

- **목적**: 기계적 문제 사전 검출
- **방법**: PR 제출 전 LLM 리뷰
- **주의사항**: 최종 판단은 인간
- **체크리스트**:
  - [ ] 버그 가능성 검사
  - [ ] 성능 문제 확인
  - [ ] 보안 취약점 스캔
  - [ ] 개선 제안 수집

### 문서화 자동화

#### API 문서 생성

- **목적**: 최신 문서 유지
- **방법**: 코드에서 자동 추출
- **주의사항**: 정확성 검증 필수
- **체크리스트**:
  - [ ] 함수 시그니처 정확성
  - [ ] 파라미터 설명 완전성
  - [ ] 예제 코드 동작 확인
  - [ ] 버전 정보 업데이트

### 성능 중심 개발 지원

#### 실시간 시스템 요구사항

- **목적**: 시스템 성능 요구사항 충족
- **방법**: 명확한 제약조건 명시
- **주의사항**: 복잡도와 성능의 균형
- **체크리스트**:
  - [ ] 응답 시간 요구사항 명시
  - [ ] 메모리 사용량 제한
  - [ ] 동시성 고려사항
  - [ ] 최적화 우선순위

## 체크리스트

### 🎯 도입 준비

- [ ] LLM 도구 선택 (기능/비용 비교)
- [ ] 프로젝트 컨텍스트 문서 준비
- [ ] 팀 교육 계획 수립
- [ ] 파일럿 프로젝트 선정

### 🔧 환경 구축

- [ ] 승인된 도구 설치
- [ ] IDE 플러그인 설정
- [ ] 프롬프트 템플릿 준비
- [ ] 보안 설정 확인

### ✅ 실행 및 검증

- [ ] 생성 코드 성능 벤치마크
- [ ] 실시간 제약 충족 확인
- [ ] 메모리 사용량 프로파일링
- [ ] 정확도 vs 속도 트레이드오프

### 📈 지속적 개선

- [ ] 도메인별 프롬프트 라이브러리
- [ ] 재사용 가능한 템플릿 구축
- [ ] 최적화 패턴 문서화
- [ ] 새로운 요구사항 대응

## 효과

- **개발 속도**: 30-50% 향상
- **문서화 커버리지**: 90% 달성
- **반복 작업**: 80% 감소
- **코드 품질**: 일관성 크게 향상

## 핵심 메시지

> **"LLM은 도구다. 마법이 아니다. 잘 쓰면 날개가 되고, 못 쓰면 족쇄가 된다."**

LLM과의 협업은 대체가 아닌 증강입니다. 인간의 창의성과 판단력은 여전히
핵심입니다. 도구를 현명하게 사용하여 더 가치 있는 일에 집중하세요.

## 🔗 관련 원칙

### 기계의 책임

- [기계가 할 수 있는 일은 기계에게 맡겨라](../../core-philosophy/principles/machine/delegate-to-machines.md) -
  LLM에 적합한 작업 위임
- [글로벌 표준을 따르라](../../core-philosophy/principles/machine/follow-global-standards.md) -
  표준 패턴 생성
- [포매팅을 자동화하라](../../core-philosophy/principles/machine/automate-formatting.md) -
  코드 스타일 자동화
- [테스트로 동적 검증하라](../../core-philosophy/principles/machine/test-dynamically.md) -
  테스트 자동 생성

### 사람의 책임

#### 명확성

- [의도를 드러내는 이름을 사용하라](../../core-philosophy/principles/human/clarity/use-intention-revealing-names.md) -
  명확한 프롬프트
- [명시적으로 표현하라](../../core-philosophy/principles/human/clarity/be-explicit.md) -
  구체적인 요구사항
- [규칙을 정의하라](../../core-philosophy/principles/human/clarity/define-rules.md) -
  LLM 활용 가이드라인

#### 단순성

- [한 번에 한 가지만 처리하라](../../core-philosophy/principles/human/simplicity/do-one-thing.md) -
  단계별 요청
- [필요한 것만 만들어라](../../core-philosophy/principles/human/simplicity/build-only-what-needed.md) -
  목적에 맞는 생성

#### 견고성

- [실패를 명시적으로 처리하라](../../core-philosophy/principles/human/robustness/handle-failures-explicitly.md) -
  LLM 출력 검증
- [인터페이스를 먼저 설계하라](../../core-philosophy/principles/human/robustness/design-interface-first.md) -
  API 설계 우선

#### 유지보수성

- [지속적으로 개선하라](../../core-philosophy/principles/human/maintainability/improve-continuously.md) -
  프롬프트 개선
- [겸손하게 소통하라](../../core-philosophy/principles/human/maintainability/communicate-humbly.md) -
  LLM과의 협업
