# 프로그래머를 위한 범주론 (Category Theory for Programmers)

Bartosz Milewski의 명저 **Category Theory for Programmers**를 출판 수준의 자연스러운 한국어 AsciiDoc(`.adoc`) 도서로 번역한 프로젝트입니다.

## 원문 출처 및 라이선스 (Original Source & License)

- **원저자:** [Bartosz Milewski](https://bartoszmilewski.com/)
- **원문 연재:** [Category Theory for Programmers: The Preface](https://bartoszmilewski.com/2014/10/28/category-theory-for-programmers-the-preface/) (총 32편: 서문 + 1부 10장 + 2부 6장 + 3부 15장)
- **라이선스:** 이 번역서는 원문과 동일한 [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) 라이선스하에 배포됩니다.
- **변경 사항:** 영어 원문을 한국어로 번역하고 AsciiDoc 도서 형식(LaTeX 수식, 구문 강조 코드 블록, 교차 참조)으로 조판했습니다.

## 프로젝트 구조

- `index.adoc`: 전체 도서를 묶는 마스터 AsciiDoc 파일
- `00a-colophon.adoc`, `00b-acknowledgements.adoc`: 판권·라이선스 고지 및 통합 감사의 글
- `00-preface.adoc` ~ `31-monads-monoids-and-categories.adoc`: 서문 및 본문 31개 장의 한국어 번역본
- `CONVENTIONS.md`: 문체, 범주론·함수형 프로그래밍 용어집, 인명 표기표, AsciiDoc 작성 규칙
- `build.sh`: HTML 및 한국어 PDF 통합 빌드 스크립트 (`ERROR:` 발생 시 실패 처리)
- `theme/korean-pdf-theme.yml`: `asciidoctor-pdf`용 한국어·수식·코드 폰트 테마 (`NanumGothic`, `D2Coding`, `STIXTwoText`, `Apple Chancery`, `Apple Symbols`)
- `scripts/pdf-math-extension.rb`: PDF 빌드 시 LaTeX 수식(`latexmath:[...]`, `[latexmath]`)을 STIX/유니코드 수학 조판으로 렌더링하는 Asciidoctor PDF 확장
- `images/`: 본문 다이어그램 및 삽화
- `source/`: 원문 아카이브
- `urls.txt`: 원문 블로그 32개 장의 URL 목록

## 빌드 방법

이 프로젝트는 [Asciidoctor](https://asciidoctor.org/)와 [Asciidoctor PDF](https://docs.asciidoctor.org/pdf-converter/latest/)로 HTML과 PDF를 빌드할 수 있습니다. (HTML 수식 렌더링은 MathJax, PDF 수식 렌더링은 `scripts/pdf-math-extension.rb`, 코드 구문 강조는 `:source-highlighter: rouge`를 사용합니다.)

```bash
# 전체 도서 HTML(index.html) + PDF(book.pdf) 동시 빌드
./build.sh

# HTML만 빌드 (기본 출력: index.html)
./build.sh html
./build.sh html ctfp-ko.html

# PDF만 빌드 (기본 출력: book.pdf)
./build.sh pdf
./build.sh pdf ctfp-ko.pdf

# 개별 챕터 HTML 빌드
asciidoctor -a imagesdir=images -a stem=latexmath -o chapter01.html 01-category-the-essence-of-composition.adoc
```

> **참고 (PDF 폰트):** `theme/korean-pdf-theme.yml`은 macOS 기본 폰트(`STIXTwoText`, `Apple Chancery`, `Apple Symbols`, `Times New Roman`)와 `~/Library/Fonts`에 설치된 `NanumGothic`, `D2Coding` 폰트를 사용합니다. `build.sh`는 `asciidoctor` / `asciidoctor-pdf`의 stderr에 `ERROR:`가 하나라도 출력되면 종료 코드가 0이어도 빌드를 실패(`exit 1`)로 처리합니다.

번역 스타일과 용어 통일 기준은 [CONVENTIONS.md](CONVENTIONS.md)를 참고해 주세요.
