# 버전 관리

## 정의

코드의 변경 이력을 체계적으로 관리하여 협업을 원활하게 하고 문제 발생 시 빠른
대응을 가능하게 하는 개발의 기본 인프라입니다.

## 이유

- 코드는 계속 변하지만 과거로 돌아갈 수 있어야 함
- 여러 사람이 동시에 작업해도 충돌 최소화
- 누가, 언제, 왜 변경했는지 추적 가능
- 실험적 시도를 안전하게 할 수 있음

## 왜 필요한가?

### 협업의 기본 도구

- **문제**: "내가 수정한 코드 누가 덮어썼어?"
- **결과**: 작업 내용 소실, 팀원 간 갈등
- **해결**: 모든 변경사항 추적과 병합 관리

### 안전한 실험 환경

- **문제**: "이거 바꾸면 망가질 것 같은데..."
- **결과**: 혁신적 시도 자체를 포기
- **해결**: 브랜치에서 마음껏 실험하고 선택적 병합

### 문제 추적의 시작점

- **문제**: "이 버그 언제부터 있었지?"
- **결과**: 원인 파악에 며칠씩 소요
- **해결**: git bisect로 문제 커밋 즉시 찾기

## 무엇을 관리하는가?

### Git 워크플로우

```mermaid
flowchart LR
    subgraph "로컬"
        A[작업 디렉토리] --> B[스테이징]
        B --> C[로컬 저장소]
    end

    subgraph "원격"
        C --> D[원격 저장소]
        D --> E[다른 개발자]
    end

    A -->|git add| B
    B -->|git commit| C
    C -->|git push| D
    D -->|git pull| A

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style C fill:#bfb,stroke:#333,stroke-width:2px
    style D fill:#fbf,stroke:#333,stroke-width:2px
```

### 브랜치 전략

```mermaid
gitGraph
    commit id: "초기 커밋"
    branch develop
    checkout develop
    commit id: "기능 개발"

    branch feature/slam-optimization
    checkout feature/slam-optimization
    commit id: "최적화 구현"
    commit id: "테스트 추가"

    checkout develop
    merge feature/slam-optimization

    branch release/1.0
    checkout release/1.0
    commit id: "버전 번호 수정"

    checkout main
    merge release/1.0 tag: "v1.0.0"

    checkout develop
    merge release/1.0
```

### 커밋 메시지 규칙

| 타입         | 설명             | 예시                                 |
| ------------ | ---------------- | ------------------------------------ |
| **feat**     | 새로운 기능 추가 | feat: 포인트 클라우드 필터링 추가    |
| **fix**      | 버그 수정        | fix: 메모리 누수 해결                |
| **refactor** | 코드 개선        | refactor: 센서 데이터 처리 로직 정리 |
| **test**     | 테스트 추가/수정 | test: 좌표 변환 단위 테스트          |
| **docs**     | 문서 수정        | docs: API 문서 업데이트              |

## 어떻게 적용하는가?

### 브랜치 관리 전략

#### Git Flow

- **목적**: 명확한 릴리즈 관리
- **방법**: 역할별 브랜치 분리
- **주의사항**: 복잡도 vs 명확성 트레이드오프
- **체크리스트**:
  - [ ] main: 프로덕션 코드
  - [ ] develop: 개발 통합
  - [ ] feature/\*: 기능 개발
  - [ ] release/\*: 릴리즈 준비
  - [ ] hotfix/\*: 긴급 수정

### 커밋 작성 원칙

#### 원자적 커밋

- **목적**: 변경사항 추적 용이
- **방법**: 한 커밋에 한 가지 변경
- **주의사항**: 너무 잘게 쪼개지 않기
- **체크리스트**:
  - [ ] 컴파일 가능한 상태
  - [ ] 테스트 통과 상태
  - [ ] 논리적 단위로 구성
  - [ ] 관련 파일 함께 커밋

#### 의미 있는 커밋 메시지

- **목적**: 히스토리 가독성
- **방법**: 구조화된 형식 사용
- **주의사항**: 미래의 자신을 위해
- **체크리스트**:
  - [ ] 제목은 50자 이내
  - [ ] 본문은 72자 줄바꿈
  - [ ] 무엇을, 왜 변경했는지
  - [ ] 이슈 번호 참조

### 코드 리뷰 프로세스

```mermaid
flowchart LR
    A[기능 개발] --> B[Pull Request]
    B --> C{자동 검증}
    C -->|통과| D[코드 리뷰]
    C -->|실패| E[수정]

    D --> F{승인}
    F -->|2명 이상| G[머지]
    F -->|피드백| E

    E --> B

    G --> H[develop 브랜치]

    style A fill:#bbf,stroke:#333,stroke-width:2px
    style G fill:#bfb,stroke:#333,stroke-width:2px
    style E fill:#fbf,stroke:#333,stroke-width:2px
```

### 충돌 해결 전략

#### 예방이 최선

- **목적**: 충돌 자체를 줄이기
- **방법**: 자주 동기화, 작은 변경
- **주의사항**: 긴 브랜치는 충돌의 온상
- **체크리스트**:
  - [ ] 매일 upstream 동기화
  - [ ] 기능별 브랜치 분리
  - [ ] 빠른 머지 주기
  - [ ] 파일 구조 정리

### 유용한 Git 설정

```bash
프로젝트/
├── 📋 .gitignore               # 무시할 파일 패턴
├── 📋 .gitattributes           # 파일별 속성
├── 📁 .github/
│   ├── 📋 pull_request_template.md
│   └── 📋 CODEOWNERS           # 코드 소유자
└── 📁 hooks/
    ├── 🔧 commit-msg           # 커밋 메시지 검증
    └── 🔧 pre-push             # 푸시 전 검증
```

## 체크리스트

### 🎯 초기 설정

- [ ] Git 사용자 정보 설정
- [ ] 브랜치 전략 선택
- [ ] 커밋 메시지 규칙 정의
- [ ] .gitignore 작성

### 🔧 워크플로우 구축

- [ ] 브랜치 보호 규칙
- [ ] PR 템플릿 작성
- [ ] 코드 리뷰 프로세스
- [ ] 자동화 훅 설정

### ✅ 일상 작업

- [ ] 의미 있는 커밋 작성
- [ ] 정기적 브랜치 정리
- [ ] 충돌 즉시 해결
- [ ] 히스토리 깔끔 유지

### 📈 개선 활동

- [ ] 커밋 통계 분석
- [ ] 병목 지점 파악
- [ ] 프로세스 최적화
- [ ] 팀 교육 실시

## 효과

- **코드 충돌**: 80% 감소
- **버그 원인 추적**: 10분 이내
- **코드 리뷰 품질**: 200% 향상
- **릴리즈 안정성**: 대폭 개선

## 핵심 메시지

> **"버전 관리는 개발팀의 타임머신이다. 과거를 추적하고 미래를 안전하게
> 만든다."**

Git은 단순한 백업 도구가 아닙니다. 협업의 기반이고 품질의 시작점입니다. 좋은
커밋 습관이 좋은 코드를 만듭니다.

## 🔗 관련 원칙

### 기계의 책임

- [규칙을 준수하라](../../principles/machine/follow-rules.md) - 일관된 커밋
  규칙과 브랜치 전략
- [기계가 할 수 있는 일은 기계에게 맡겨라](../../principles/machine/delegate-to-machines.md) -
  Git hooks와 자동화

### 사람의 책임

- [일관된 용어를 사용하라](../../principles/human/clarity/use-consistent-terms.md) -
  커밋 메시지의 일관성
- [코드를 더 나은 상태로 남겨라](../../principles/human/maintainability/leave-code-better.md) -
  의미 있는 커밋 작성
- [지속적으로 개선하라](../../principles/human/maintainability/improve-continuously.md) -
  버전 관리 프로세스 개선
- [겸손하게 소통하라](../../principles/human/maintainability/communicate-humbly.md) -
  코드 리뷰 문화
- [명시적으로 표현하라](../../principles/human/clarity/be-explicit.md) - 명확한
  커밋 메시지
- [모든 것에 책임과 역할을 정의하라](../../principles/human/maintainability/define-responsibilities.md) -
  CODEOWNERS를 통한 책임 명시
