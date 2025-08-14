# 역할과 책임 재정의

## 정의

사람, 기계, AI가 각자의 강점을 살려 최대의 시너지를 내는 협업 체계입니다.

## 이유

- 각 주체마다 고유한 강점이 있음
- 약점을 보완하려 하지 말고 강점에 집중
- 전체 생산성의 극대화
- 미래 지향적 개발 문화 구축

## 3주체의 역할

```mermaid
graph TB
    subgraph "협업 주체"
        H[👨‍💻 사람<br/>Human]
        M[⚙️ 기계<br/>Machine]
        A[🤖 AI<br/>LLM]
    end

    subgraph "핵심 역할"
        H --> H1[창조자]
        H --> H2[최종 결정권자]
        H --> H3[방향성 설정]

        M --> M1[규칙 실행자]
        M --> M2[반복 작업]
        M --> M3[결정적 처리]

        A --> A1[경험 실행자]
        A --> A2[분석 작업]
        A --> A3[확률적 처리]
    end

    style H fill:#bbf,stroke:#333,stroke-width:2px
    style M fill:#fbf,stroke:#333,stroke-width:2px
    style A fill:#bfb,stroke:#333,stroke-width:2px
```

## 역할 분담 원칙

### 👨‍💻 사람의 일

- **창의적 문제 해결**: 새로운 알고리즘, 아키텍처 설계
- **의사 결정**: 트레이드오프 판단, 우선순위 설정
- **품질 기준 설정**: 무엇이 "좋은 코드"인지 정의
- **컨텍스트 이해**: 비즈니스 요구사항 해석

### ⚙️ 기계의 일

- **포맷팅**: 일관된 코드 스타일 적용
- **정적 분석**: 규칙 기반 오류 검출
- **테스트 실행**: 자동화된 검증
- **빌드/배포**: CI/CD 파이프라인

### 🤖 AI의 일

- **코드 생성**: 명세에 따른 구현
- **문서화**: API 문서, 주석 작성
- **리팩토링 제안**: 패턴 인식 기반 개선
- **코드 리뷰**: 잠재적 문제 분석

## 실제 워크플로우

```mermaid
sequenceDiagram
    participant H as 사람
    participant A as AI
    participant M as 기계

    H->>H: 요구사항 분석
    H->>H: 아키텍처 설계
    H->>A: 인터페이스 명세 전달

    A->>A: 코드 구현
    A->>A: 테스트 작성
    A->>H: 초안 제출

    H->>H: 코드 리뷰
    H->>M: 코드 커밋

    M->>M: 포맷팅 검사
    M->>M: 정적 분석
    M->>M: 테스트 실행
    M->>M: 빌드 & 배포

    M-->>H: 결과 피드백
```

## 핵심 메시지

> **"사람은 각자 잘하는 것을 하면 된다"**

## 관련 원칙

- [역할과 책임](../core-philosophy/roles-and-responsibilities.md)
- [기계에게 위임하라](../principles/machine/delegate-to-machines.md)
- [책임을 정의하라](../principles/human/maintainability/define-responsibilities.md)
