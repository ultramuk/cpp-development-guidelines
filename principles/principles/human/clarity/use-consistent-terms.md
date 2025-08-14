# 일관된 용어를 사용하라

## 정의

동일한 개념은 프로젝트 전체에서 동일한 용어로 표현.

## 이유

- 개념 혼동 방지
- 코드 검색 효율성 향상
- 커뮤니케이션 오류 감소
- 학습 곡선 완화
- 인지 부하 감소

## 적용

### ✅ 좋은 예

```pseudocode
// Consistent terminology for same concept
function getUserById(id) { return findUser(id) }
function updateUser(user) { return saveUser(user) }
function deleteUser(id) { return removeUser(id) }

// Unified action verbs throughout codebase
getData()        // always use 'get' for retrieval
deleteRecord()   // always use 'delete' for removal
createOrder()    // always use 'create' for new items

// Consistent domain vocabulary
customer = findCustomerById(123)    // always 'customer' for buyers
order = createOrder(customer)       // always 'order' for purchases
payment = processPayment(order)     // always 'payment' for transactions
```

### ❌ 나쁜 예

```pseudocode
// Same concept, different names confuse readers
function getUser(id) { return user }
function fetchCustomer(id) { return customer }  // same thing as user?
function retrieveClient(id) { return client }   // same thing as user?

// Same name, different concepts create ambiguity
function load(filename) { return fileContents }      // file loading
function load(userId) { return userData }            // data loading
function load(configName) { return configuration }   // config loading

// Inconsistent abbreviations require mental translation
usr = getCurrentUsr()           // abbreviated
user = validateUser()          // full word
u = getU()                     // single letter - what is this?
```

## 관련 원칙

- [의도를 드러내는 이름을 사용하라](./use-intention-revealing-names.md)
- [규칙을 정의하라](./define-rules.md)
- [모듈명과 파일명을 일치시켜라](./match-module-filename.md)
