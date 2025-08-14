# Doxygen 매개변수 관리 가이드

이 문서는 Doxygen 설정 파일(`doxyfile`)의 주요 매개변수를 효과적으로 관리하기
위한 가이드입니다. 각 매개변수는 기능별로 그룹화되어 있으며, 설명, 사용 가능한
값, 기본값, 명확한 이해를 위한 예시를 포함합니다.

이 설정 파일은 CMake와 같은 빌드 시스템과 함께 작동하여 변수를 동적으로 설정할
수 있도록 설계되었습니다(`@VAR_NAME@` 형식 사용).

---

## Ⅰ. 기본 프로젝트 설정

프로젝트의 이름, 버전, 설명과 같은 기본 정보를 구성합니다.

### `PROJECT_NAME`

- **설명**: 프로젝트의 이름을 지정합니다. 생성된 문서의 제목과 헤더 등 다양한
  곳에서 사용됩니다.
- **값**: 문자열 (빌드 시스템 변수 사용 권장)
- **기본값**: `"My Project"`
- **예시**: `PROJECT_NAME = "@PROJECT_NAME@"`

### `PROJECT_NUMBER`

- **설명**: 프로젝트의 버전 번호 또는 리비전을 지정합니다.
- **값**: 문자열 (빌드 시스템 변수 사용 권장)
- **기본값**: (없음)
- **예시**: `PROJECT_NUMBER = "@PROJECT_VERSION@"`

### `PROJECT_BRIEF`

- **설명**: 프로젝트의 한 줄 요약을 추가합니다. 각 문서 페이지의 상단에
  표시됩니다.
- **값**: 문자열 (빌드 시스템 변수 사용 권장)
- **기본값**: (없음)
- **예시**: `PROJECT_BRIEF = "@PROJECT_DESCRIPTION@"`

### `OUTPUT_DIRECTORY`

- **설명**: 문서가 생성될 최상위 디렉토리 경로를 지정합니다.
- **값**: 디렉토리 경로 (빌드 시스템 변수 사용 권장)
- **기본값**: (현재 디렉토리)
- **예시**: `OUTPUT_DIRECTORY = "@DOXYGEN_OUTPUT_DIRECTORY@"`

### `OUTPUT_LANGUAGE`

- **설명**: 생성된 문서의 언어를 선택합니다.
- **값**: `English`, `Korean`, `Japanese` 등 지원되는 언어
- **기본값**: `English`
- **예시**: `OUTPUT_LANGUAGE = English`

---

## Ⅱ. 소스 입력 및 분석 설정

문서화할 소스 파일의 위치, 인코딩, 추출할 내용을 제어합니다.

### `INPUT`

- **설명**: 문서화할 소스 파일 및 디렉토리 목록을 지정합니다.
- **값**: 파일 또는 디렉토리 경로 (빌드 시스템 변수 사용 권장)
- **기본값**: (없음)
- **예시**: `INPUT = "@DOXYGEN_INPUT@"`

### `RECURSIVE`

- **설명**: `INPUT`에 지정된 디렉토리의 하위 디렉토리를 재귀적으로 검색할지
  설정합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `RECURSIVE = YES`

### `FILE_PATTERNS`

- **설명**: `INPUT` 디렉토리 내에서 검색할 파일 확장자 패턴을 지정합니다.
- **값**: 와일드카드 패턴 목록 (예: `*.cpp *.h`)
- **기본값**: (다양한 기본 확장자 패턴)
- **예시**: `FILE_PATTERNS = *.cpp *.h *.hpp`

### `EXCLUDE`

- **설명**: 문서화에서 제외할 파일 또는 디렉토리 목록을 지정합니다.
- **값**: 파일 또는 디렉토리 경로 목록
- **기본값**: (없음)
- **예시**: `EXCLUDE =`

### `INPUT_ENCODING`

- **설명**: 소스 파일의 문자 인코딩을 지정합니다.
- **값**: `UTF-8`, `EUC-KR` 등 `iconv`에서 지원하는 인코딩
- **기본값**: `UTF-8`
- **예시**: `INPUT_ENCODING = UTF-8`

### `EXTRACT_ALL`

- **설명**: 문서화 주석이 없는 코드도 문서에 포함할지 결정합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `EXTRACT_ALL = NO`

### `EXTRACT_PRIVATE`

- **설명**: 클래스의 `private` 멤버를 문서에 포함할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `EXTRACT_PRIVATE = NO`

### `CPP_CLI_SUPPORT`

- **설명**: C++/CLI 문법을 지원할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `CPP_CLI_SUPPORT = YES`

---

## Ⅲ. 출력 형식 설정 (HTML & LaTeX)

HTML 및 LaTeX 문서 생성과 관련된 옵션을 제어합니다.

### `GENERATE_HTML`

- **설명**: HTML 형식의 문서를 생성할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GENERATE_HTML = YES`

### `HTML_OUTPUT`

- **설명**: 생성된 HTML 문서가 저장될 디렉토리 이름을 지정합니다.
- **값**: 디렉토리 이름
- **기본값**: `html`
- **예시**: `HTML_OUTPUT = html`

### `GENERATE_TREEVIEW`

- **설명**: 탐색을 돕는 트리 형태의 사이드 패널을 생성할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `GENERATE_TREEVIEW = YES`

### `GENERATE_LATEX`

- **설명**: LaTeX 형식의 문서를 생성할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GENERATE_LATEX = YES`

### `LATEX_OUTPUT`

- **설명**: 생성된 LaTeX 문서가 저장될 디렉토리 이름을 지정합니다.
- **값**: 디렉토리 이름
- **기본값**: `latex`
- **예시**: `LATEX_OUTPUT = latex`

---

## Ⅳ. 다이어그램 및 그래프 설정 (Graphviz)

클래스 상속 계층 구조, 호출 그래프와 같은 시각적 다이어그램 생성 옵션을
제어합니다.

### `HAVE_DOT`

- **설명**: 다이어그램 생성을 위해 `dot` 도구를 사용할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `HAVE_DOT = YES`

### `UML_LOOK`

- **설명**: UML 스타일의 클래스 다이어그램을 생성합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `UML_LOOK = YES`

### `GRAPHICAL_HIERARCHY`

- **설명**: 클래스 상속 계층 구조의 그래픽 표현을 생성합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GRAPHICAL_HIERARCHY = YES`

### `DIRECTORY_GRAPH`

- **설명**: 디렉토리 구조를 보여주는 그래프를 생성합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `DIRECTORY_GRAPH = YES`

### `CALL_GRAPH`

- **설명**: 각 함수가 호출하는 다른 함수들을 보여주는 호출 그래프를 생성합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `CALL_GRAPH = YES`

### `CALLER_GRAPH`

- **설명**: 각 함수를 호출하는 다른 함수들을 보여주는 호출자 그래프를
  생성합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `CALLER_GRAPH = YES`

### `MAX_DOT_GRAPH_DEPTH`

- **설명**: 복잡성을 관리하기 위해 그래프의 최대 깊이를 제한합니다.
- **값**: 정수
- **기본값**: `0` (무제한)
- **예시**: `MAX_DOT_GRAPH_DEPTH = 5`

### `DOT_IMAGE_FORMAT`

- **설명**: `dot`으로 생성할 이미지 형식을 지정합니다.
- **값**: `png`, `svg`, `jpg` 등
- **기본값**: `png`
- **예시**: `DOT_IMAGE_FORMAT = svg`

### `INTERACTIVE_SVG`

- **설명**: 형식이 `svg`일 때 확대/축소 및 이동이 가능한 대화형 이미지를
  만듭니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `INTERACTIVE_SVG = YES`

---

## Ⅴ. 경고 및 로깅 설정

문서 생성 과정에서 발생하는 경고 메시지를 제어합니다.

### `QUIET`

- **설명**: 일반 메시지가 표준 출력으로 전송되지 않도록 합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `QUIET = YES`

### `WARNINGS`

- **설명**: 경고 메시지를 활성화하거나 비활성화합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `WARNINGS = YES`

### `WARN_IF_UNDOCUMENTED`

- **설명**: 문서화 주석이 없는 코드 요소에 대해 경고를 표시합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `WARN_IF_UNDOCUMENTED = YES`

### `WARN_LOGFILE`

- **설명**: 경고 및 오류 메시지를 지정된 파일에 기록합니다.
- **값**: 파일 경로
- **기본값**: (없음, stderr로 출력)
- **예시**: `WARN_LOGFILE = doxygen-warnings.log`

---

## Ⅵ. 고급 사용자 정의 설정

문서의 내용과 표현에 대한 세밀한 제어를 위한 고급 기능입니다.

### `IMAGE_PATH`

- **설명**: 문서에 사용되는 이미지 파일을 찾을 수 있는 추가 경로를 지정합니다.
- **값**: 디렉토리 경로 목록
- **기본값**: (없음)
- **예시**: `IMAGE_PATH =`

### `INCLUDE_PATH`

- **설명**: 소스 코드에서 `#include`로 참조되는 헤더 파일의 경로를 지정합니다.
- **값**: 디렉토리 경로 목록
- **기본값**: (없음)
- **예시**: `INCLUDE_PATH =`

### `PREDEFINED`

- **설명**: 소스 코드 분석 전에 정의될 전처리기 매크로를 설정합니다.
- **값**: `macro` 또는 `macro=definition` 형식의 목록
- **기본값**: (없음)
- **예시**: `PREDEFINED =`

### `EXCLUDE_SYMBOLS`

- **설명**: 특정 패턴과 일치하는 심볼을 문서에서 제외합니다.
- **값**: 심볼 이름 패턴 목록
- **기본값**: (없음)
- **예시**: `EXCLUDE_SYMBOLS =`

### `ALIASES`

- **설명**: 자주 사용되는 Doxygen 명령어를 자신만의 간단한 명령어로 대체합니다.
- **값**: `name=definition` 형식의 목록
- **기본값**: (없음)
- **예시**: `ALIASES =`

### `TAGFILES`

- **설명**: 다른 Doxygen 프로젝트의 태그 파일을 연결하여 외부 문서 링크를
  만듭니다.
- **값**: `tagfile=documentation_location` 형식의 목록
- **기본값**: (없음)
- **예시**: `TAGFILES =`

### `SORT_MEMBER_DOCS`

- **설명**: 문서에 표시될 때 클래스 멤버의 정렬 순서를 제어합니다.
- **값**: `YES` (알파벳 순서) | `NO` (선언 순서)
- **기본값**: `YES`
- **예시**: `SORT_MEMBER_DOCS = NO`

### `FULL_PATH_NAMES`

- **설명**: 파일 목록에서 전체 경로를 표시할지 결정합니다. `STRIP_FROM_PATH`와
  함께 사용됩니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `FULL_PATH_NAMES = YES`

### `STRIP_FROM_PATH`

- **설명**: `FULL_PATH_NAMES`가 `YES`일 때, 파일 경로에서 지정된 부분을 제거하여
  상대 경로처럼 보이게 만듭니다.
- **값**: 제거할 경로 (빌드 시스템 변수 사용 권장)
- **기본값**: (doxygen 실행 디렉토리)
- **예시**: `STRIP_FROM_PATH = "@PROJECT_SOURCE_DIR@"`

---

## Ⅶ. 특수 목록 생성 옵션

`\todo`, `\bug`와 같은 특정 명령어를 기반으로 특수 목록 페이지를 생성합니다.

### `GENERATE_TODOLIST`

- **설명**: `\todo` 명령어로 작성된 내용을 수집하여 'To-Do List' 페이지를
  만듭니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GENERATE_TODOLIST = YES`

### `GENERATE_TESTLIST`

- **설명**: `\test` 명령어로 작성된 내용을 수집하여 'Test List' 페이지를
  만듭니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GENERATE_TESTLIST = YES`

### `GENERATE_BUGLIST`

- **설명**: `\bug` 명령어로 작성된 내용을 수집하여 'Bug List' 페이지를 만듭니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GENERATE_BUGLIST = YES`

### `GENERATE_DEPRECATEDLIST`

- **설명**: `\deprecated` 명령어로 작성된 내용을 수집하여 'Deprecated API List'
  페이지를 만듭니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `GENERATE_DEPRECATEDLIST = YES`

---

## Ⅷ. 소스 브라우징 옵션

생성된 문서 내에서 소스 코드를 직접 탐색하는 것과 관련된 옵션을 구성합니다.

### `SOURCE_BROWSER`

- **설명**: 문서화된 각 파일과 멤버의 소스 코드를 볼 수 있는 기능을
  활성화합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `SOURCE_BROWSER = YES`

### `INLINE_SOURCES`

- **설명**: 멤버의 소스 코드를 해당 상세 설명 섹션에 직접 삽입합니다.
  `SOURCE_BROWSER`가 활성화되어야 합니다.
- **값**: `YES | NO`
- **기본값**: `NO`
- **예시**: `INLINE_SOURCES = YES`

### `STRIP_CODE_COMMENTS`

- **설명**: 소스 브라우저에 표시되는 코드에서 주석을 제거할지 설정합니다.
- **값**: `YES | NO`
- **기본값**: `YES`
- **예시**: `STRIP_CODE_COMMENTS = YES`
