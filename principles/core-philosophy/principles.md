# 가독성의 원칙

## 🎯 근본 원칙: 책임의 분리

> **"반복적인 작업은 기계에게, 창의적인 문제 해결은 사람에게"**

모든 원칙의 출발점입니다.

---

## 🤖 기계의 책임: 자동화

### 핵심 원칙

- **[기계가 할 수 있는 일은 기계에게 맡겨라](../principles/machine/delegate-to-machines.md)**

### 대표적인 예시

- **환경 통일**: "내 컴퓨터에서는 되는데" 방지
- **포맷팅 자동화**: 코드 스타일 논쟁 종결
- **정적 분석**: 컴파일 전 문제 발견
- **테스트 자동화**: 동작 보장의 안전망

---

## 🧠 사람의 책임: 창조

### 인간 중심 핵심 원칙

- **[가독성을 최우선으로 하라](../principles/human/readability-first.md)**

### 2.1 명확성 (Clarity)

- **의도를 드러내는 이름**: `tmp` → `transformation_matrix`
- **코드로 설명하라**: 주석보다 명확한 코드
- **일관된 용어 사용**: 하나의 개념, 하나의 단어

### 2.2 단순성 (Simplicity)

- **필요한 것만 만들어라**: YAGNI 원칙
- **한 번에 한 가지만**: 단일 책임
- **평면적 구조 선호**: Early return으로 중첩 제거

### 2.3 견고성 (Robustness)

- **실패를 명시적으로 처리**: 에러 숨기지 않기
- **인터페이스 우선 설계**: 계약을 먼저
- **매직넘버 제거**: `0.001` → `CONVERGENCE_THRESHOLD`

### 2.4 유지보수성 (Maintainability)

- **명확한 책임 분리**: 모듈의 경계
- **예측 가능한 구조**: 놀라움 최소화
- **보이스카우트 규칙**: 더 나은 상태로

---

## 📚 세부 원칙들

더 자세한 내용은 각 원칙별 문서를 참조하세요:

### 기계의 책임

- [환경을 통일하라](../principles/machine/unify-environment.md)
- [글로벌 표준을 따르라](../principles/machine/follow-global-standards.md)
- [규칙을 준수하라](../principles/machine/follow-rules.md)
- [포매팅을 자동화하라](../principles/machine/automate-formatting.md)
- [정적 검증을 활용하라](../principles/machine/use-static-analysis.md)
- [테스트로 동적 검증하라](../principles/machine/test-dynamically.md)

### 사람의 책임

#### 명확성

- [의도를 드러내는 이름을 사용하라](../principles/human/clarity/use-intention-revealing-names.md)
- [코드로 설명하라](../principles/human/clarity/explain-with-code.md)
- [명시적으로 표현하라](../principles/human/clarity/be-explicit.md)
- [일관된 용어를 사용하라](../principles/human/clarity/use-consistent-terms.md)
- [규칙을 정의하라](../principles/human/clarity/define-rules.md)
- [긍정문으로 작성하라](../principles/human/clarity/use-positive-statements.md)
- [복잡한 조건을 명시적으로 관리하라](../principles/human/clarity/manage-complex-conditions.md)
- [모듈명과 파일명을 일치시켜라](../principles/human/clarity/match-module-filename.md)

#### 단순성

- [필요한 것만 만들어라](../principles/human/simplicity/build-only-what-needed.md)
- [한 번에 한 가지만 처리하라](../principles/human/simplicity/do-one-thing.md)
- [가장 좁은 범위에서 변수를 선언하라](../principles/human/simplicity/narrow-variable-scope.md)
- [전역변수를 사용하지 마라](../principles/human/simplicity/avoid-global-variables.md)
- [중첩보다 평면을 선택하라](../principles/human/simplicity/prefer-flat-over-nested.md)
- [파일당 하나의 컴포넌트만 작성하라](../principles/human/simplicity/one-component-per-file.md)
- [생성자를 단순하게 유지하라](../principles/human/simplicity/keep-constructors-simple.md)
- [필요한 것만 최적화하라](../principles/human/simplicity/optimize-only-what-needed.md)
- [가능한 작게 만들어라](../principles/human/simplicity/make-it-small.md)

#### 견고성

- [실패를 명시적으로 처리하라](../principles/human/robustness/handle-failures-explicitly.md)
- [에러를 즉시 처리하라](../principles/human/robustness/handle-errors-immediately.md)
- [인터페이스를 먼저 설계하라](../principles/human/robustness/design-interface-first.md)
- [매직넘버를 사용하지 마라](../principles/human/robustness/avoid-magic-numbers.md)
- [암시적 타입 변환을 피하라](../principles/human/robustness/avoid-implicit-conversions.md)
- [불변성을 선호하라](../principles/human/robustness/prefer-immutability.md)
- [가능한 정적 할당을 하라](../principles/human/robustness/prefer-static-allocation.md)
- [라이프사이클을 명확히 하라](../principles/human/robustness/clarify-lifecycle.md)

#### 유지보수성

- [모든 것에 책임과 역할을 정의하라](../principles/human/maintainability/define-responsibilities.md)
- [예상 가능한 곳에 배치하라](../principles/human/maintainability/place-predictably.md)
- [필요한 것만 노출하라](../principles/human/maintainability/expose-only-necessary.md)
- [외부 의존성을 명확히 하라](../principles/human/maintainability/clarify-external-dependencies.md)
- [의존성을 명시적으로 선언하라](../principles/human/maintainability/declare-dependencies-explicitly.md)
- [순환 의존성을 만들지 마라](../principles/human/maintainability/avoid-circular-dependencies.md)
- [일관된 의존성 순서를 유지하라](../principles/human/maintainability/maintain-consistent-dependency-order.md)
- [지속적으로 개선하라](../principles/human/maintainability/improve-continuously.md)
- [코드를 더 나은 상태로 남겨라](../principles/human/maintainability/leave-code-better.md)
- [겸손하게 소통하라](../principles/human/maintainability/communicate-humbly.md)
