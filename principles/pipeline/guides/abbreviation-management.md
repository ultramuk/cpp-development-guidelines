# 축약어 관리

## 정의

코드에서 사용하는 축약어를 체계적으로 관리하여 모든 팀원이 동일한 이해를 갖도록
하는 커뮤니케이션 표준화입니다.

## 이유

- 축약어는 필요악이지만 남용하면 암호가 됨
- 도메인마다 같은 축약어가 다른 의미
- 신규 팀원의 코드 이해도 직결
- AI 도구의 정확한 해석 지원

## 왜 필요한가?

### 축약어 혼란의 해결

- **문제**: "PT가 Point? Pointer? Processing Time?"
- **결과**: 코드 읽기 속도 50% 저하
- **해결**: 명확한 축약어 사전과 컨텍스트 정의

### 도메인 특화 용어 관리

- **문제**: SLAM 분야의 EKF, IMU, VO 등 전문 용어
- **결과**: 도메인 지식 없이는 코드 이해 불가
- **해결**: 도메인별 용어집 작성 및 교육

### 글로벌 협업 지원

- **문제**: 문화권별로 다른 축약 습관
- **결과**: 의사소통 오류와 버그 발생
- **해결**: 표준화된 축약어 규칙

## 무엇을 관리하는가?

### 축약어 분류 체계

```mermaid
graph TB
    subgraph "축약어 카테고리"
        A[표준 축약어<br/>Standard]
        B[도메인 축약어<br/>Domain]
        C[프로젝트 축약어<br/>Project]
        D[금지 축약어<br/>Forbidden]
    end

    A --> A1[HTTP, API, URL<br/>업계 표준]
    B --> B1[IMU, LIDAR, GPS<br/>SLAM 도메인]
    C --> C1[특정 프로젝트<br/>고유 용어]
    D --> D1[tmp, val, mgr<br/>모호한 축약]

    subgraph "관리 원칙"
        E[3글자 이상]
        F[발음 가능]
        G[중복 방지]
        H[일관성]
    end

    style A fill:#bfb,stroke:#333,stroke-width:2px
    style B fill:#bbf,stroke:#333,stroke-width:2px
    style C fill:#fbf,stroke:#333,stroke-width:2px
    style D fill:#fbb,stroke:#333,stroke-width:2px
```

### 축약어 승인 프로세스

```mermaid
flowchart LR
    A[축약어 제안] --> B{기존 사전 확인}
    B -->|있음| C[기존 사용]
    B -->|없음| D[팀 리뷰]

    D --> E{승인 기준}
    E -->|명확성| F[승인]
    E -->|모호함| G[거절/수정]

    F --> H[사전 등록]
    H --> I[문서 업데이트]
    I --> J[팀 공지]

    G --> K[대안 제시]
    K --> A

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style F fill:#bfb,stroke:#333,stroke-width:2px
    style G fill:#fbb,stroke:#333,stroke-width:2px
```

### 축약어 사전 구조

| 축약어      | 전체 이름                 | 카테고리 | 설명             | 사용 예시               |
| ----------- | ------------------------- | -------- | ---------------- | ----------------------- |
| **IMU**     | Inertial Measurement Unit | 도메인   | 관성 측정 장치   | imu_data, ImuSensor     |
| **EKF**     | Extended Kalman Filter    | 도메인   | 확장 칼만 필터   | ekf_state, EkfPredictor |
| **PC**      | Point Cloud               | 프로젝트 | 3D 점군 데이터   | pc_processor, PcFilter  |
| **~~tmp~~** | temporary                 | 금지     | 모호한 임시 변수 | 사용 금지               |

## 어떻게 적용하는가?

### 축약어 사전 관리

```bash
프로젝트/
├── 📁 docs/
│   ├── 📋 abbreviations.md         # 축약어 사전
│   ├── 📋 domain-glossary.md       # 도메인 용어집
│   └── 📋 naming-examples.md       # 명명 예시
├── 📁 scripts/
│   ├── 🔧 check_abbreviations.py   # 축약어 검사
│   └── 🔧 update_dictionary.py     # 사전 업데이트
└── 📋 .abbr-whitelist              # 허용 축약어 목록
```

### 축약어 생성 규칙

#### 기본 원칙

- **목적**: 일관되고 예측 가능한 축약
- **방법**: 표준화된 규칙 적용
- **주의사항**: 과도한 축약 방지
- **체크리스트**:
  - [ ] 3글자 이상 유지
  - [ ] 첫 글자 + 주요 자음
  - [ ] 발음 가능 여부
  - [ ] 기존 축약어와 충돌 확인

#### 도메인별 규칙

- **목적**: 분야별 관례 존중
- **방법**: 업계 표준 우선
- **주의사항**: 독자적 축약 최소화
- **체크리스트**:
  - [ ] 학술 논문 표기 확인
  - [ ] 오픈소스 프로젝트 참조
  - [ ] 표준 문서 검토
  - [ ] 팀 내 합의

### 축약어 사용 가이드

#### 변수명에서의 사용

- **목적**: 간결하면서도 명확한 이름
- **방법**: 컨텍스트 고려
- **주의사항**: 스코프가 넓을수록 명확히
- **체크리스트**:
  - [ ] 로컬 변수는 짧게 허용
  - [ ] 멤버 변수는 명확히
  - [ ] 전역은 축약 최소화
  - [ ] 타입명은 풀네임 권장

## 체크리스트

### 🎯 초기 설정

- [ ] 도메인 용어 수집
- [ ] 기존 코드 분석
- [ ] 표준 축약어 정의
- [ ] 금지 목록 작성

### 📚 문서화

- [ ] 축약어 사전 작성
- [ ] 카테고리별 분류
- [ ] 사용 예시 추가
- [ ] 검색 기능 구현

### ✅ 적용 및 검증

- [ ] 코드 리뷰 체크리스트
- [ ] 자동 검사 도구
- [ ] 신규 축약어 프로세스
- [ ] 정기 업데이트

### 📈 지속적 관리

- [ ] 사용 빈도 분석
- [ ] 혼란 사례 수집
- [ ] 사전 정제
- [ ] 교육 자료 갱신

## 효과

- **코드 가독성**: 40% 향상
- **온보딩 시간**: 30% 단축
- **커뮤니케이션 오류**: 70% 감소
- **AI 도구 정확도**: 50% 향상

## 핵심 메시지

> **"축약어는 편의가 아닌 규칙이다. 모두가 같은 언어를 말할 때 진정한 협업이
> 시작된다."**

축약어는 필요하지만 남용하면 독이 됩니다. 명확한 규칙과 공유된 사전이 있을 때만
사용하세요. 새로운 팀원도 즉시 이해할 수 있어야 좋은 축약어입니다.

## 🔗 관련 원칙

### 사람의 책임

#### 명확성

- [의도를 드러내는 이름을 사용하라](../../core-philosophy/principles/human/clarity/use-intention-revealing-names.md) -
  축약어도 의도가 명확해야
- [명시적으로 표현하라](../../core-philosophy/principles/human/clarity/be-explicit.md) -
  애매한 축약 금지
- [일관된 용어를 사용하라](../../core-philosophy/principles/human/clarity/use-consistent-terms.md) -
  축약어 일관성
- [규칙을 정의하라](../../core-philosophy/principles/human/clarity/define-rules.md) -
  축약어 생성 규칙

#### 유지보수성

- [모든 것에 책임과 역할을 정의하라](../../core-philosophy/principles/human/maintainability/define-responsibilities.md) -
  축약어 관리 책임
- [예상 가능한 곳에 배치하라](../../core-philosophy/principles/human/maintainability/place-predictably.md) -
  축약어 사전 위치
- [겸손하게 소통하라](../../core-philosophy/principles/human/maintainability/communicate-humbly.md) -
  새로운 팀원 배려
