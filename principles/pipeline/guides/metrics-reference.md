# 메트릭 레퍼런스

## 정의

프로젝트에서 사용하는 모든 측정 단위, 좌표계, 데이터 형식을 표준화하여 일관성
있는 시스템을 구축하는 기준 문서입니다.

## 이유

- 단위 불일치는 치명적 버그의 원인
- 좌표계 혼란은 SLAM의 가장 큰 난제
- 명확한 기준이 있어야 통합 가능
- AI 도구가 정확한 변환 코드 생성

## 왜 필요한가?

### 화성 탐사선의 교훈

- **문제**: 미터법과 야드파운드법 혼용
- **결과**: 1억 2500만 달러 탐사선 추락
- **해결**: 모든 단위의 명시적 정의와 검증

### 좌표계 지옥 탈출

- **문제**: "오른손? 왼손? Z축이 위? 앞?"
- **결과**: 센서 통합 시 매번 디버깅 지옥
- **해결**: 프로젝트 표준 좌표계 정의

### 데이터 형식 통일

- **문제**: 타임스탬프가 밀리초? 마이크로초? epoch?
- **결과**: 동기화 오류와 데이터 손실
- **해결**: 명확한 데이터 형식 명세

## 무엇을 정의하는가?

### 메트릭 체계 구조

```mermaid
graph TB
    subgraph "메트릭 카테고리"
        A[물리 단위<br/>Physical Units]
        B[좌표계<br/>Coordinate Systems]
        C[시간 기준<br/>Time Reference]
        D[데이터 형식<br/>Data Formats]
    end

    subgraph "세부 정의"
        A --> A1["길이: 미터(m)"]
        A --> A2["각도: 라디안(rad)"]
        A --> A3["시간: 초(s)"]

        B --> B1["월드: ENU"]
        B --> B2["로봇: ROS REP-103"]
        B --> B3[센서별 정의]

        C --> C1[시스템 시간]
        C --> C2[센서 시간]
        C --> C3[동기화 방법]

        D --> D1[포인트 클라우드]
        D --> D2[이미지 형식]
        D --> D3[메시지 구조]
    end

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style B fill:#bfb,stroke:#333,stroke-width:2px
    style C fill:#fbf,stroke:#333,stroke-width:2px
    style D fill:#fbb,stroke:#333,stroke-width:2px
```

### 표준 단위 체계

| 물리량     | 단위   | 기호 | 변환         | 주의사항           |
| ---------- | ------ | ---- | ------------ | ------------------ |
| **거리**   | 미터   | m    | 1km = 1000m  | 항상 SI 단위       |
| **각도**   | 라디안 | rad  | 180° = π rad | 디그리 변환 명시   |
| **시간**   | 초     | s    | 1ms = 0.001s | 정밀도 명시        |
| **주파수** | 헤르츠 | Hz   | -            | 샘플링 레이트      |
| **속도**   | m/s    | m/s  | -            | 선속도/각속도 구분 |

## 어떻게 적용하는가?

### 좌표계 정의 및 변환

```mermaid
flowchart LR
    subgraph "좌표계 체인"
        A[월드<br/>ENU] --> B[로봇<br/>Base]
        B --> C[센서<br/>Optical]
        C --> D[이미지<br/>Pixel]
    end

    A -->|T_world_base| B
    B -->|T_base_sensor| C
    C -->|K_intrinsic| D

    subgraph "변환 행렬"
        E[4x4 동차 변환]
        F[3x3 회전 행렬]
        G[3x1 이동 벡터]
    end

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style B fill:#bfb,stroke:#333,stroke-width:2px
    style C fill:#fbf,stroke:#333,stroke-width:2px
```

### 메트릭 문서 구조

```bash
프로젝트/
├── 📁 config/metrics/
│   ├── 📋 units.yaml               # 단위 정의
│   ├── 📋 coordinates.yaml         # 좌표계 정의
│   ├── 📋 time_sync.yaml          # 시간 동기화
│   └── 📋 data_formats.yaml       # 데이터 형식
├── 📁 docs/
│   ├── 📋 metrics_reference.md    # 통합 레퍼런스
│   └── 📁 diagrams/               # 시각적 설명
│       └── 🖼️ coordinate_frames.png
└── 📁 tools/
    ├── 🔧 unit_converter.py        # 단위 변환 도구
    └── 🔧 validate_metrics.py      # 검증 스크립트
```

### 단위 안전성 구현

#### 컴파일 타임 단위 검사

- **목적**: 단위 오류 사전 방지
- **방법**: 강타입 단위 시스템
- **주의사항**: 성능 오버헤드 최소화
- **체크리스트**:
  - [ ] 단위 타입 정의
  - [ ] 자동 변환 금지
  - [ ] 명시적 변환 함수
  - [ ] 단위 출력 지원

#### 런타임 검증

- **목적**: 범위 및 일관성 검사
- **방법**: 센서 데이터 검증
- **주의사항**: 성능 영향 고려
- **체크리스트**:
  - [ ] 물리적 범위 검사
  - [ ] 단위 일관성 확인
  - [ ] 이상치 감지
  - [ ] 로깅 및 알림

### 시간 동기화 전략

#### 시간 기준 통일

- **목적**: 멀티 센서 동기화
- **방법**: 공통 시간축 정의
- **주의사항**: 지연 시간 보상
- **체크리스트**:
  - [ ] 시스템 클럭 선택
  - [ ] NTP/PTP 동기화
  - [ ] 타임스탬프 형식
  - [ ] 시간대 처리

### 데이터 형식 표준화

#### 포인트 클라우드 형식

- **목적**: 일관된 3D 데이터 처리
- **방법**: 표준 구조체 정의
- **주의사항**: 메모리 효율성
- **체크리스트**:
  - [ ] XYZ 좌표 순서
  - [ ] 색상 정보 포함
  - [ ] 강도값 정의
  - [ ] 압축 형식

## 체크리스트

### 🎯 기준 수립

- [ ] 프로젝트 단위계 결정
- [ ] 좌표계 체계 정의
- [ ] 시간 기준 선택
- [ ] 데이터 형식 표준화

### 📚 문서화

- [ ] 레퍼런스 문서 작성
- [ ] 시각적 다이어그램
- [ ] 변환 공식 명시
- [ ] 예제 코드 제공

### ✅ 구현 및 검증

- [ ] 타입 안전 구현
- [ ] 변환 함수 작성
- [ ] 단위 테스트
- [ ] 통합 검증

### 📈 유지보수

- [ ] 센서 추가 시 업데이트
- [ ] 버그 사례 기록
- [ ] 성능 모니터링
- [ ] 도구 개선

## 효과

- **단위 오류**: 99% 방지
- **통합 시간**: 60% 단축
- **디버깅 시간**: 70% 감소
- **시스템 신뢰성**: 대폭 향상

## 핵심 메시지

> **"측정할 수 없으면 관리할 수 없다. 단위가 명확해야 시스템이 명확해진다."**

화성 탐사선을 추락시킨 것은 기술이 아니라 단위였습니다. 모든 숫자에는 단위가
있어야 하고, 모든 좌표에는 기준이 있어야 합니다. 명확한 메트릭 정의가 안정적인
시스템의 시작입니다.

## 🔗 관련 원칙

### 기계의 책임

- [글로벌 표준을 따르라](../../core-philosophy/principles/machine/follow-global-standards.md) -
  SI 단위계 등 표준 준수
- [정적 검증을 활용하라](../../core-philosophy/principles/machine/use-static-analysis.md) -
  컴파일 타임 단위 검사
- [테스트로 동적 검증하라](../../core-philosophy/principles/machine/test-dynamically.md) -
  런타임 범위 검증

### 사람의 책임

#### 명확성

- [명시적으로 표현하라](../../core-philosophy/principles/human/clarity/be-explicit.md) -
  단위 명시적 표기
- [일관된 용어를 사용하라](../../core-philosophy/principles/human/clarity/use-consistent-terms.md) -
  일관된 단위 체계
- [규칙을 정의하라](../../core-philosophy/principles/human/clarity/define-rules.md) -
  좌표계 변환 규칙

#### 견고성

- [매직넘버를 사용하지 마라](../../core-philosophy/principles/human/robustness/avoid-magic-numbers.md) -
  물리 상수 명명
- [암시적 타입 변환을 피하라](../../core-philosophy/principles/human/robustness/avoid-implicit-conversions.md) -
  단위 자동 변환 금지
- [실패를 명시적으로 처리하라](../../core-philosophy/principles/human/robustness/handle-failures-explicitly.md) -
  범위 벗어남 처리

#### 유지보수성

- [예상 가능한 곳에 배치하라](../../core-philosophy/principles/human/maintainability/place-predictably.md) -
  메트릭 정의 위치
- [의존성을 명시적으로 선언하라](../../core-philosophy/principles/human/maintainability/declare-dependencies-explicitly.md) -
  단위 의존성
