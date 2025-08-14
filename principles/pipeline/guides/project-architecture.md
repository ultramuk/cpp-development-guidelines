# 프로젝트 아키텍처

## 정의

시스템의 전체 구조와 구성 요소 간의 관계를 명확히 정의하여 모든 개발자가 큰
그림을 이해하고 일관된 설계를 유지하도록 하는 설계 청사진입니다.

## 이유

- 아키텍처 없는 개발은 미로 만들기
- 명확한 구조가 있어야 확장 가능
- 의존성 관리와 모듈화의 기초
- AI 도구가 전체 맥락을 이해

## 왜 필요한가?

### 스파게티 코드 방지

- **문제**: "이 함수가 왜 여기 있지?" 끝없는 의문
- **결과**: 순환 의존성과 강한 결합
- **해결**: 명확한 레이어와 책임 분리

### 확장성의 확보

- **문제**: 새 기능 추가 시마다 전체 수정
- **결과**: 개발 속도 기하급수적 감소
- **해결**: 모듈화된 플러그인 아키텍처

### 팀 협업의 기반

- **문제**: 각자 다른 방식으로 구현
- **결과**: 통합 불가능한 코드 조각들
- **해결**: 공통 아키텍처 패턴 적용

## 무엇을 정의하는가?

### SLAM 시스템 아키텍처

```mermaid
graph TB
    subgraph "Frontend"
        A[Sensor Interface]
        B[Feature Extraction]
        C[Data Association]
    end

    subgraph "Backend"
        D[Graph Optimization]
        E[Loop Closure]
        F[Map Management]
    end

    subgraph "Core"
        G[State Estimator]
        H[Coordinate Manager]
        I[Time Synchronizer]
    end

    A --> B
    B --> C
    C --> G
    G --> D
    D --> E
    E --> F

    H -.-> A
    H -.-> G
    I -.-> A
    I -.-> G

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style G fill:#bfb,stroke:#333,stroke-width:2px
    style D fill:#fbf,stroke:#333,stroke-width:2px
```

### 레이어드 아키텍처

| 레이어             | 책임              | 의존 방향 | 주요 컴포넌트            |
| ------------------ | ----------------- | --------- | ------------------------ |
| **Application**    | 사용자 인터페이스 | ↓         | Visualizer, Config       |
| **Service**        | 비즈니스 로직     | ↓         | SLAM Pipeline, Mapping   |
| **Domain**         | 핵심 도메인 모델  | ↓         | Pose, Map, Feature       |
| **Infrastructure** | 외부 시스템 연동  | -         | Sensor, Storage, Network |

## 어떻게 적용하는가?

### 모듈 설계 원칙

```mermaid
flowchart LR
    subgraph "모듈 구조"
        A[Public API] --> B[Implementation]
        B --> C[Internal]

        D[Dependencies] --> B
        E[Tests] --> A
        E --> B
    end

    subgraph "설계 원칙"
        F[단일 책임]
        G[인터페이스 분리]
        H[의존성 역전]
        I[개방-폐쇄]
    end

    F --> A
    G --> A
    H --> D
    I --> B

    style A fill:#bfb,stroke:#333,stroke-width:2px
    style F fill:#bbf,stroke:#333,stroke-width:2px
```

### 프로젝트 구조

```bash
slam_framework/
├── 📁 modules/                    # 핵심 모듈
│   ├── 📁 frontend/              # 프론트엔드
│   │   ├── 📁 include/           # 공개 헤더
│   │   ├── 📁 src/               # 구현
│   │   └── 📁 test/              # 테스트
│   ├── 📁 backend/               # 백엔드
│   └── 📁 core/                  # 코어
├── 📁 apps/                      # 애플리케이션
│   ├── 📁 slam_node/             # 메인 실행
│   └── 📁 tools/                 # 유틸리티
├── 📁 interfaces/                # 인터페이스 정의
│   └── 📋 sensor_interface.h
├── 📁 third_party/               # 외부 라이브러리
└── 📋 architecture.md            # 아키텍처 문서
```

### 의존성 관리

#### 의존성 규칙

- **목적**: 순환 의존 방지
- **방법**: 레이어 간 단방향 의존
- **주의사항**: 인터페이스를 통한 역전
- **체크리스트**:
  - [ ] 상위 레이어는 하위 레이어만 의존
  - [ ] 구현이 아닌 인터페이스 의존
  - [ ] 외부 라이브러리 격리
  - [ ] 의존성 그래프 시각화

#### 모듈 간 통신

- **목적**: 느슨한 결합 유지
- **방법**: 이벤트/메시지 기반
- **주의사항**: 성능과 복잡도 균형
- **체크리스트**:
  - [ ] 명확한 메시지 프로토콜
  - [ ] 비동기 통신 지원
  - [ ] 에러 처리 전략
  - [ ] 모니터링 포인트

### 확장성 설계

#### 플러그인 시스템

- **목적**: 새 기능 추가 용이
- **방법**: 동적 로딩 지원
- **주의사항**: 인터페이스 버전 관리
- **체크리스트**:
  - [ ] 플러그인 인터페이스 정의
  - [ ] 등록/해제 메커니즘
  - [ ] 설정 관리 시스템
  - [ ] 호환성 검증

### 성능 고려사항

#### 병렬 처리 설계

- **목적**: 멀티코어 활용 극대화
- **방법**: 태스크 기반 병렬화
- **주의사항**: 동기화 오버헤드
- **체크리스트**:
  - [ ] 병렬 가능 영역 식별
  - [ ] 스레드 풀 관리
  - [ ] 락 프리 자료구조
  - [ ] 성능 프로파일링

## 체크리스트

### 🎯 아키텍처 설계

- [ ] 시스템 요구사항 분석
- [ ] 아키텍처 패턴 선택
- [ ] 모듈 분할 설계
- [ ] 인터페이스 정의

### 📚 문서화

- [ ] 아키텍처 다이어그램
- [ ] 모듈 책임 명세
- [ ] 의존성 그래프
- [ ] 설계 결정 근거

### ✅ 구현 및 검증

- [ ] 프로토타입 구현
- [ ] 아키텍처 리뷰
- [ ] 성능 테스트
- [ ] 확장성 검증

### 📈 진화 관리

- [ ] 아키텍처 부채 추적
- [ ] 리팩토링 계획
- [ ] 새로운 요구사항 반영
- [ ] 교훈 문서화

## 효과

- **개발 속도**: 후반부 2배 향상
- **버그 발생**: 60% 감소
- **코드 재사용**: 300% 증가
- **유지보수 비용**: 50% 절감

## 핵심 메시지

> **"좋은 아키텍처는 변경을 수용한다. 나쁜 아키텍처는 변경을 두려워한다."**

아키텍처는 코드의 뼈대입니다. 튼튼한 뼈대 위에서만 건강한 시스템이 자랄 수
있습니다. 처음부터 완벽할 필요는 없지만, 진화 가능해야 합니다.

## 🔗 관련 원칙

### 사람의 책임

#### 단순성

- [한 번에 한 가지만 처리하라](../../core-philosophy/principles/human/simplicity/do-one-thing.md) -
  단일 책임 원칙
- [중첩보다 평면을 선택하라](../../core-philosophy/principles/human/simplicity/prefer-flat-over-nested.md) -
  계층 단순화
- [파일당 하나의 컴포넌트만 작성하라](../../core-philosophy/principles/human/simplicity/one-component-per-file.md) -
  모듈 분리

#### 견고성

- [인터페이스를 먼저 설계하라](../../core-philosophy/principles/human/robustness/design-interface-first.md) -
  계약 기반 설계
- [라이프사이클을 명확히 하라](../../core-philosophy/principles/human/robustness/clarify-lifecycle.md) -
  생명주기 관리

#### 유지보수성

- [모든 것에 책임과 역할을 정의하라](../../core-philosophy/principles/human/maintainability/define-responsibilities.md) -
  모듈 책임 분리
- [예상 가능한 곳에 배치하라](../../core-philosophy/principles/human/maintainability/place-predictably.md) -
  구조 예측 가능성
- [필요한 것만 노출하라](../../core-philosophy/principles/human/maintainability/expose-only-necessary.md) -
  캡슐화
- [외부 의존성을 명확히 하라](../../core-philosophy/principles/human/maintainability/clarify-external-dependencies.md) -
  의존성 관리
- [의존성을 명시적으로 선언하라](../../core-philosophy/principles/human/maintainability/declare-dependencies-explicitly.md) -
  명시적 의존성
- [순환 의존성을 만들지 마라](../../core-philosophy/principles/human/maintainability/avoid-circular-dependencies.md) -
  의존성 방향
- [일관된 의존성 순서를 유지하라](../../core-philosophy/principles/human/maintainability/maintain-consistent-dependency-order.md) -
  의존성 정렬
- [지속적으로 개선하라](../../core-philosophy/principles/human/maintainability/improve-continuously.md) -
  아키텍처 진화
