# 기준 문서의 필요성

## 정의

명확한 기준 문서는 협업의 기초이며, AI 시대에는 더욱 필수적입니다.

## 이유

### AI 시대의 특성

- **사람**: 반복 학습으로 어느 정도 수렴 가능
- **AI**: 메모라이징만 하고 아직 학습하지 않음
- **결론**: 명확한 기준 없이는 반드시 발산

### 경험에서 배운 교훈

**기준이 있을 때:**

- "문서 3번 항목 보세요" → 끝
- 불필요한 논쟁 없음
- 일관된 품질 유지

**기준이 없을 때:**

- 자기 소견대로 진행
- 매번 같은 논쟁 반복
- 결국 파멸로 향함

## 적용

### ✅ 좋은 예: 기준이 있을 때

```mermaid
sequenceDiagram
    participant Dev as 개발자
    participant Lead as 팀 리드
    participant Doc as 문서

    Dev->>Lead: 좌표계는 어떻게 처리하나요?
    Lead->>Dev: metrics-reference.md 2.3절 참고
    Dev->>Doc: 문서 확인
    Doc-->>Dev: ROS REP-103 표준 사용
    Dev->>Dev: 구현 시작

    Note over Dev,Lead: 30초 만에 해결!
```

### ❌ 나쁜 예: 기준이 없을 때

```mermaid
graph LR
    A[개발자 A: 왼손 좌표계] --> D[2시간 후...]
    B[개발자 B: 오른손 좌표계] --> D
    C[개발자 C: Unity 좌표계?] --> D
    D --> E[아직도 논쟁 중...]

    style D fill:#f96,stroke:#333,stroke-width:2px
    style E fill:#f66,stroke:#333,stroke-width:2px
```

## 핵심 메시지

> **"협업은 타인과만 하는 게 아니다. 내일의 나도, AI도 협업 대상이다."**

## 관련 원칙

- [규칙을 정의하라](../principles/human/clarity/define-rules.md)
- [역할과 책임](../core-philosophy/roles-and-responsibilities.md)
- [규칙을 준수하라](../principles/machine/follow-rules.md)
