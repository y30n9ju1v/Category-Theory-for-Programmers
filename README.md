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
- `images/`: 본문 다이어그램 및 삽화
- `source/`: 원문 아카이브
- `urls.txt`: 원문 블로그 32개 장의 URL 목록

## 빌드 방법

개별 저장소에서는 Asciidoctor로 HTML 문법과 내용을 검증합니다.

```bash
# 전체 도서 HTML 빌드
asciidoctor -o index.html index.adoc

# 개별 챕터 HTML 빌드
asciidoctor -a imagesdir=images -a stem=latexmath -o chapter01.html 01-category-the-essence-of-composition.adoc
```

PDF는 상위 [open-publishing-workspace](https://github.com/y30n9ju1v/open-publishing-workspace)의 통합 `asciidoc-typst` 파이프라인에서 생성합니다. 이 저장소에는 생성된 PDF나 PDF 전용 빌드 도구를 보관하지 않습니다.

번역 스타일과 용어 통일 기준은 [CONVENTIONS.md](CONVENTIONS.md)를 참고해 주세요.
