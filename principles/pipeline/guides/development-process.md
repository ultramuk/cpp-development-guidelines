# 개발 프로세스

## 정의

요구사항부터 배포까지 일관된 품질을 보장하는 체계적인 개발 워크플로우와 각
단계별 검증 기준입니다.

## 이유

- 프로세스 없는 개발은 도박과 같음
- 예측 가능한 일정과 품질 확보
- 팀원 간 역할과 책임 명확화
- AI 도구와의 효과적인 협업 체계

## 왜 필요한가?

### 카오스에서 질서로

- **문제**: "오늘 뭐 하지?" 매일 아침의 고민
- **결과**: 중요한 일은 미루고 급한 일만 처리
- **해결**: 명확한 우선순위와 진행 단계

### 품질의 일관성

- **문제**: 개발자마다 다른 품질 기준
- **결과**: 코드 품질의 천차만별
- **해결**: 각 단계별 명확한 검증 기준

### 협업의 동기화

- **문제**: "나는 끝났는데 너는?"
- **결과**: 통합 시점의 대혼란
- **해결**: 동기화된 개발 리듬

## 무엇을 정의하는가?

### 개발 프로세스 플로우

```mermaid
flowchart TB
    subgraph "Planning"
        A[요구사항 분석] --> B[설계]
        B --> C[태스크 분할]
    end

    subgraph "Development"
        C --> D[TDD: Red]
        D --> E[TDD: Green]
        E --> F[TDD: Refactor]
        F --> D
    end

    subgraph "Verification"
        F --> G[코드 리뷰]
        G --> H[통합 테스트]
        H --> I[성능 검증]
    end

    subgraph "Deployment"
        I --> J[스테이징]
        J --> K[프로덕션]
        K --> L[모니터링]
    end

    L --> M{피드백}
    M --> A

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style F fill:#bfb,stroke:#333,stroke-width:2px
    style K fill:#fbf,stroke:#333,stroke-width:2px
```

### 스프린트 구조

| 단계     | 기간  | 주요 활동                  | 산출물          |
| -------- | ----- | -------------------------- | --------------- |
| **계획** | 1일   | 백로그 정제, 스프린트 목표 | 스프린트 백로그 |
| **개발** | 8일   | 구현, 테스트, 문서화       | 동작하는 코드   |
| **리뷰** | 0.5일 | 데모, 피드백 수집          | 개선 사항       |
| **회고** | 0.5일 | 프로세스 개선              | 액션 아이템     |

## 어떻게 적용하는가?

### TDD 사이클 실천

```mermaid
flowchart LR
    subgraph "TDD 단계"
        A[요구사항] --> B[실패 테스트]
        B --> C[최소 구현]
        C --> D[테스트 통과]
        D --> E[리팩토링]
        E --> F[확인]
    end

    subgraph "AI 협업"
        B --> G[AI: 테스트 생성]
        C --> H[AI: 구현 제안]
        E --> I[AI: 개선 제안]
    end

    F --> A

    style B fill:#fbb,stroke:#333,stroke-width:2px
    style D fill:#bfb,stroke:#333,stroke-width:2px
    style E fill:#bbf,stroke:#333,stroke-width:2px
```

### 브랜치 전략과 워크플로우

```bash
main
├── develop
│   ├── feature/slam-optimization
│   ├── feature/sensor-fusion
│   └── feature/ui-update
├── release/v1.2
└── hotfix/critical-bug

워크플로우:
1. feature 브랜치에서 개발
2. develop에 PR 생성
3. 코드 리뷰 및 CI 통과
4. develop에 머지
5. release 브랜치 생성
6. QA 및 버그 수정
7. main에 머지 및 태그
```

### 코드 리뷰 프로세스

#### PR 체크리스트

- **목적**: 일관된 품질 보장
- **방법**: 체계적 검토
- **주의사항**: 건설적 피드백
- **체크리스트**:
  - [ ] 기능 요구사항 충족
  - [ ] 테스트 커버리지 확인
  - [ ] 코딩 컨벤션 준수
  - [ ] 성능 영향 검토

#### 리뷰 우선순위

- **목적**: 효율적인 리뷰
- **방법**: 중요도별 순서
- **주의사항**: 병목 현상 방지
- **체크리스트**:
  - [ ] 아키텍처 변경 우선
  - [ ] 보안 관련 즉시
  - [ ] 버그 수정 빠르게
  - [ ] 리팩토링 여유 있게

### 일일 스탠드업

#### 3가지 질문

- **목적**: 진행 상황 공유
- **방법**: 15분 이내 완료
- **주의사항**: 문제 해결이 아닌 공유
- **체크리스트**:
  - [ ] 어제 한 일
  - [ ] 오늘 할 일
  - [ ] 방해 요소
  - [ ] 도움 필요 사항

### 지속적 개선

#### 스프린트 회고

- **목적**: 프로세스 개선
- **방법**: 구조화된 회고
- **주의사항**: 비난이 아닌 개선
- **체크리스트**:
  - [ ] 잘한 점 (Keep)
  - [ ] 문제점 (Problem)
  - [ ] 시도할 점 (Try)
  - [ ] 액션 아이템

## 체크리스트

### 🎯 프로세스 수립

- [ ] 개발 방법론 선택
- [ ] 단계별 정의
- [ ] 역할과 책임 명시
- [ ] 도구 체인 구성

### 📋 템플릿 준비

- [ ] PR 템플릿
- [ ] 이슈 템플릿
- [ ] 회고 템플릿
- [ ] 릴리즈 노트 템플릿

### ✅ 실행 및 모니터링

- [ ] 스프린트 운영
- [ ] 메트릭 수집
- [ ] 병목 지점 파악
- [ ] 지속적 조정

### 📈 성과 측정

- [ ] 개발 속도 (Velocity)
- [ ] 결함 밀도
- [ ] 사이클 타임
- [ ] 팀 만족도

## 효과

- **예측 가능성**: 80% 향상
- **결함 발견**: 개발 단계에서 70%
- **배포 주기**: 2주 → 3일
- **팀 만족도**: 상위 20%

## 핵심 메시지

> **"프로세스는 창의성을 제한하지 않는다. 오히려 창의성을 위한 안전망을
> 제공한다."**

좋은 프로세스는 팀을 자유롭게 합니다. 무엇을 해야 할지 명확할 때, 어떻게 할지에
집중할 수 있습니다. 프로세스를 따르되, 개선을 멈추지 마세요.

## 🔗 관련 원칙

### 기계의 책임

- [기계가 할 수 있는 일은 기계에게 맡겨라](../../core-philosophy/principles/machine/delegate-to-machines.md) -
  CI/CD 자동화
- [환경을 통일하라](../../core-philosophy/principles/machine/unify-environment.md) -
  개발 환경 표준화
- [테스트로 동적 검증하라](../../core-philosophy/principles/machine/test-dynamically.md) -
  TDD 사이클

### 사람의 책임

#### 명확성

- [코드로 설명하라](../../core-philosophy/principles/human/clarity/explain-with-code.md) -
  자체 문서화
- [규칙을 정의하라](../../core-philosophy/principles/human/clarity/define-rules.md) -
  프로세스 규칙

#### 단순성

- [필요한 것만 만들어라](../../core-philosophy/principles/human/simplicity/build-only-what-needed.md) -
  스프린트 목표
- [한 번에 한 가지만 처리하라](../../core-philosophy/principles/human/simplicity/do-one-thing.md) -
  작은 PR

#### 견고성

- [실패를 명시적으로 처리하라](../../core-philosophy/principles/human/robustness/handle-failures-explicitly.md) -
  에러 처리
- [에러를 즉시 처리하라](../../core-philosophy/principles/human/robustness/handle-errors-immediately.md) -
  빠른 피드백

#### 유지보수성

- [지속적으로 개선하라](../../core-philosophy/principles/human/maintainability/improve-continuously.md) -
  스프린트 회고
- [코드를 더 나은 상태로 남겨라](../../core-philosophy/principles/human/maintainability/leave-code-better.md) -
  보이스카우트 규칙
- [겸손하게 소통하라](../../core-philosophy/principles/human/maintainability/communicate-humbly.md) -
  팀 협업
