# 순환 의존성을 만들지 마라

## 정의

모듈 간의 의존 관계가 순환하지 않도록 설계하여 단방향 의존성 유지.

## 이유

- 컴파일/빌드 문제 방지
- 테스트 독립성 확보
- 모듈 재사용성 향상
- 코드 이해도 향상
- 리팩토링 용이성

## 적용

### ✅ 좋은 예

```text
// One-way dependency: Controller -> Service -> Repository
class Controller:
    service: Service

    function handleRequest(data):
        result = service.process(data)
        return formatResponse(result)

class Service:
    repository: Repository

    function process(data):
        validData = validate(data)
        return repository.save(validData)

class Repository:
    // No reference to Service or Controller
    function save(data):
        return database.insert(data)
```

### ❌ 나쁜 예

```text
// Circular dependency - both classes reference each other
class OrderService:
    userService: UserService

    function createOrder(userId):
        user = userService.getUser(userId)
        // ...

class UserService:
    orderService: OrderService  // Circular!

    function getUser(id):
        orders = orderService.getUserOrders(id)
        // ...
```

## 관련 원칙

- [의존성을 명시적으로 선언하라](./declare-dependencies-explicitly.md)
- [모든 것에 책임과 역할을 정의하라](./define-responsibilities.md)
- [인터페이스를 먼저 설계하라](../robustness/design-interface-first.md)
