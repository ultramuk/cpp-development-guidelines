# 외부 의존성을 명확히 하라

## 정의

외부 라이브러리, API, 서비스에 대한 의존성을 명확히 문서화하고 격리.

## 이유

- 의존성 추적 용이
- 업그레이드 영향 파악
- 테스트 모킹 가능
- 대체 구현 용이
- 보안 취약점 관리

## 적용

### ✅ 좋은 예

```text
// Wrap external dependency in abstraction
interface HttpClient:
    function get(url: String) -> Response
    function post(url: String, data: Object) -> Response

class ApiClient implements HttpClient:
    // External library isolated here
    private client: ExternalHttpLibrary

    function get(url: String) -> Response:
        // Wrap external library behavior
        response = client.request("GET", url)
        return normalizeResponse(response)

    function post(url: String, data: Object) -> Response:
        response = client.request("POST", url, data)
        return normalizeResponse(response)

// Business logic depends on interface, not library
class UserService:
    httpClient: HttpClient  // Interface, not concrete library

    function getUser(id: String):
        return httpClient.get("/users/" + id)
```

### ❌ 나쁜 예

```text
// Direct usage of external library everywhere
class OrderController:
    function createOrder(data):
        // Direct external library call
        axios.post("https://api.external.com/orders", data)

class UserController:
    function getUser(id):
        // Same external library scattered
        axios.get("https://api.external.com/users/" + id)

// Hidden global dependency
function saveData(data):
    // Implicit dependency on global object
    window.localStorage.setItem("data", data)

function loadData():
    // Another hidden dependency
    return window.localStorage.getItem("data")
```

## 관련 원칙

- [의존성을 명시적으로 선언하라](./declare-dependencies-explicitly.md)
- [인터페이스를 먼저 설계하라](../robustness/design-interface-first.md)
- [순환 의존성을 만들지 마라](./avoid-circular-dependencies.md)
