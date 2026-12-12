# 『프로그래머를 위한 범주론』 한국어 번역 가이드

이 문서는 Bartosz Milewski의 *Category Theory for Programmers*를 출판 수준의 자연스러운 한국어 AsciiDoc(`.adoc`) 도서로 번역하기 위한 공동 지침입니다. 모든 번역가와 검수자는 문체, 용어, AsciiDoc 문법의 일관성을 유지하기 위해 이 가이드를 따릅니다.

---

## 1. 문체와 어조 (Tone & Register)

- **기본 문체**: 친절하고 명쾌하며 신뢰감을 주는 기술서 **하십시오체(`~합니다`, `~습니다`, `~살펴보겠습니다`)**를 사용합니다.
- **원저자의 호흡 유지**: 원서는 추상적인 수학 개념인 범주론을 프로그래머의 시각과 직관으로 풀어낸 재치 있고 명쾌한 안내서입니다. 딱딱한 수학 논문투나 기계적인 번역투를 피하고, 저자가 독자에게 직접 말을 걸며 "아하!" 하는 깨달음을 나누듯 생동감 있게 풀어씁니다.
- **번역투 지양 원칙**:
  - **불필요한 수동태 제거**: `"is defined as ..."` → `"...로 정의됩니다"`만 반복하지 말고, 문맥에 따라 `"...로 정의합니다"`처럼 능동적으로 씁니다.
  - **대명사 남용 금지**: 영어의 `"we"`, `"you"`, `"it"`을 매번 `"우리는"`, `"당신은"`, `"그것은"`으로 직역하지 않습니다. 문맥상 자연스럽게 생략하거나 `"독자 여러분"`, `"이 사상"` 등으로 바꿉니다.
  - **긴 관계절 분리**: 영어의 긴 한 문장을 억지로 한 문장에 우겨 넣지 말고, 한국어 호흡에 맞게 두 문장으로 나누어 가독성을 높입니다.
  - **직관과 형식의 조화**: 가환 도식(commutative diagram)이나 수식을 설명할 때 기호만 나열하지 않고, 독자가 머릿속으로 화살표의 흐름을 자연스럽게 따라갈 수 있도록 명확한 어순으로 정리합니다.
  - **유머와 비유 살리기**: 돼지(piggies)와 폭죽(fireworks), 고딕 성당의 버팀벽(flying buttress), 장님과 코끼리, 원저자의 C++과 하스켈(Haskell)에 대한 재치 있는 농담 등은 한국어 독자에게도 자연스럽게 읽히도록 살려 번역합니다.
- **외래어·영문 병기 원칙**:
  - 핵심 범주론·프로그래밍 용어가 **책(또는 해당 장)에서 처음 등장할 때**는 `한글 용어(English term)` 형태로 영문을 괄호 안에 병기합니다. 예: `범주(category)`, `사상(morphism)`, `함자(functor)`, `보편 구성(universal construction)`.
  - 이후에는 아래 용어집의 통일된 한글 용어만 사용합니다.
  - 한국 개발자들 사이에서 영문 음차가 압도적으로 통용되는 용어는 무리하게 순화하지 않고 정착된 표기를 사용합니다(예: `타입`, `모노이드`, `모나드`, `코모나드`, `프로함자`, `토포스`, `하스켈`, `템플릿`).

---

## 2. 용어집 (Terminology Glossary)

### 2.1 1부: 범주 · 타입 · 대수적 자료형 · 함자 · 자연 변환

| English | 권장 한국어 표기 | 비고 |
| --- | --- | --- |
| category | 범주 | 첫 등장 시 `범주(category)` |
| object | 대상 | 첫 등장 시 `대상(object)` (프로그래밍의 객체와 구분) |
| morphism / arrow | 사상 / 화살표 | 원문이 `arrow`면 `화살표`, `morphism`이면 `사상(morphism)` |
| composition | 합성 | 첫 등장 시 `합성(composition)` |
| associativity | 결합 법칙 | |
| identity / identity morphism | 항등 / 항등 사상 | 첫 등장 시 `항등 사상(identity morphism)` |
| domain / codomain | 정의역 / 공역 | |
| source / target | 출발 대상(원천) / 도착 대상(표적) | 맥락에 따라 `출발 대상`, `도착 대상` |
| isomorphism | 동형 사상 | 두 대상이 동형일 때 `동형(isomorphic)` |
| epimorphism / monomorphism | 전사 사상 / 단사 사상 | 첫 등장 시 `에피모피즘(epimorphism)`/`모노모피즘(monomorphism)` 병기 가능 |
| type | 타입 | `자료형`은 `대수적 자료형` 등 관용 표현에만 사용 |
| set / **Set** | 집합 / **Set** | 집합과 함수의 범주 **Set**은 볼드체 영문 유지 |
| bottom (`⊥`) | 바텀(`⊥`) | 첫 등장 시 `바텀(bottom)` |
| pure function | 순수 함수 | |
| side effect | 부수 효과 | |
| memoization | 메모이제이션 | 첫 등장 시 `메모이제이션(memoization)` |
| empty set / `Void` | 공집합 / ``Void`` | 타입명은 코드 표기 유지 |
| singleton set / unit type (`()`) | 단원 집합 / 유닛 타입(``()``) | |
| preorder / partial order / total order | 원순서 / 부분 순서 / 전순서 | |
| poset | 부분 순서 집합(poset) | |
| hom-set | 홈 집합(hom-set) | 첫 등장 시 영문 병기 |
| thin category | 얇은 범주 | |
| discrete category | 이산 범주 | |
| monoid | 모노이드 | 첫 등장 시 `모노이드(monoid)` |
| Kleisli category | 클라이슬리 범주 | 첫 등장 시 `클라이슬리 범주(Kleisli category)` |
| Kleisli arrow | 클라이슬리 화살표 | |
| fish operator (`>=>`) | 물고기 연산자(``>=>``) | |
| universal construction | 보편 구성 | 첫 등장 시 `보편 구성(universal construction)` |
| initial object / terminal object | 초기 대상 / 종결 대상 | |
| duality / opposite category (`C^{op}`) | 쌍대성 / 반대 범주 | |
| product / coproduct | 곱 / 쌍대곱 | 첫 등장 시 `곱(product)`, `쌍대곱(coproduct)` |
| projection / injection | 사영 / 단사(주입) | 곱의 `사영(projection)`, 쌍대곱의 `주입(injection)` |
| algebraic data type (ADT) | 대수적 자료형 | 첫 등장 시 `대수적 자료형(algebraic data type, ADT)` |
| product type / sum type | 곱 타입 / 합 타입 | |
| tagged union / discriminated union | 태그드 유니온 | |
| functor | 함자 | 첫 등장 시 `함자(functor)` |
| endofunctor | 자기 함자 | 첫 등장 시 `자기 함자(endofunctor)` |
| covariant / contravariant | 공변 / 반변 | 첫 등장 시 `공변(covariant)`, `반변(contravariant)` |
| bifunctor | 쌍함자 | 첫 등장 시 `쌍함자(bifunctor)` |
| profunctor | 프로함자 | 첫 등장 시 `프로함자(profunctor)` |
| functoriality | 함자성 | |
| type constructor / data constructor | 타입 생성자 / 데이터 생성자 | |
| parametric polymorphism | 매개변수 다형성 | |
| ad-hoc polymorphism | 임시 다형성(ad-hoc polymorphism) | |
| function type / exponential object | 함수 타입 / 지수 대상 | |
| currying / uncurrying | 커링 / 언커링 | |
| Cartesian closed category (CCC) | 데카르트 닫힌 범주(CCC) | |
| natural transformation | 자연 변환 | 첫 등장 시 `자연 변환(natural transformation)` |
| component | 성분 | 자연 변환의 `성분(component)` |
| naturality condition / square | 자연성 조건 / 자연성 사각형 | |
| horizontal / vertical composition | 수평 합성 / 수직 합성 | |
| functor category | 함자 범주 | |
| 2-category | 2-범주 | |

### 2.2 2부: 선언형 프로그래밍 · 극한 · 자유 모노이드 · 표현 가능 함자 · 요네다

| English | 권장 한국어 표기 | 비고 |
| --- | --- | --- |
| declarative / imperative programming | 선언형 프로그래밍 / 명령형 프로그래밍 | |
| limit / colimit | 극한 / 쌍대극한 | 첫 등장 시 `극한(limit)`, `쌍대극한(colimit)` |
| cone / cocone | 뿔 / 쌍대뿔 | 첫 등장 시 `뿔(cone)`, `쌍대뿔(cocone)` |
| apex | 꼭짓점 | 뿔의 꼭짓점(apex) |
| equalizer / coequalizer | 동등자 / 쌍대동등자 | |
| pullback / pushout | 당김(풀백) / 밀어냄(푸시아웃) | 첫 등장 시 영문 병기 후 `풀백`/`푸시아웃` 또는 `당김`/`밀어냄`으로 장 내 통일 (권장: `풀백(pullback)`, `푸시아웃(pushout)`) |
| continuous functor | 연속 함자 | |
| free monoid | 자유 모노이드 | |
| forgetful functor | 망각 함자 | 첫 등장 시 `망각 함자(forgetful functor)` |
| monoid homomorphism | 모노이드 준동형 사상 | |
| representable functor | 표현 가능 함자 | 첫 등장 시 `표현 가능 함자(representable functor)` |
| hom-functor | 홈 함자 | |
| Yoneda lemma | 요네다 보조정리 | 첫 등장 시 `요네다 보조정리(Yoneda lemma)` |
| Yoneda embedding | 요네다 매장 | 첫 등장 시 `요네다 매장(Yoneda embedding)` |
| presheaf | 준층(presheaf) | |
| continuation-passing style (CPS) | 연속 전달 방식(CPS) | |

### 2.3 3부: 수반 · 모나드 · 코모나드 · 대수 · 끝/쌍대끝 · 칸 확장 · 토포스 · 로비어 이론

| English | 권장 한국어 표기 | 비고 |
| --- | --- | --- |
| adjunction | 수반 | 첫 등장 시 `수반(adjunction)` |
| left adjoint / right adjoint | 왼쪽 수반 / 오른쪽 수반 | |
| unit / counit | 단위(unit) / 쌍대단위(counit) | |
| triangle identities | 삼각 항등식 | |
| free/forgetful adjunction | 자유/망각 수반 | |
| monad | 모나드 | 첫 등장 시 `모나드(monad)` |
| bind (`>>=`) / return / join | 바인드(``>>=``) / ``return`` / ``join`` | 하스켈 식별자는 코드 표기 유지 |
| monad laws | 모나드 법칙 | |
| monoidal category | 모노이드 범주 | 첫 등장 시 `모노이드 범주(monoidal category)` |
| comonad | 코모나드 | 첫 등장 시 `코모나드(comonad)` |
| extract / duplicate / extend | ``extract`` / ``duplicate`` / ``extend`` | |
| F-algebra / F-coalgebra | F-대수 / F-쌍대대수 | 첫 등장 시 `F-대수(F-algebra)` |
| carrier | 운반체(carrier) | 대수의 기반 대상 |
| initial algebra / terminal coalgebra | 초기 대수 / 종결 쌍대대수 | |
| Lambek's lemma | 람베크의 보조정리 | |
| catamorphism / anamorphism | 카타모피즘 / 아나모피즘 | |
| algebra for a monad / Eilenberg-Moore algebra | 모나드의 대수 / 아일렌베르크-무어 대수 | |
| end / coend | 끝 / 쌍대끝 | 첫 등장 시 `끝(end)`, `쌍대끝(coend)` |
| wedge / cowedge | 쐐기 / 쌍대쐐기 | |
| dinatural transformation | 이자연 변환(dinatural transformation) | |
| Ninja Yoneda lemma | 닌자 요네다 보조정리 | |
| Kan extension (left / right) | 칸 확장 (왼쪽 / 오른쪽 칸 확장) | 첫 등장 시 `칸 확장(Kan extension)` |
| enriched category | 풍부화된 범주 | 첫 등장 시 `풍부화된 범주(enriched category)` |
| topos / topoi | 토포스 | 복수형도 한국어에서는 `토포스` 또는 `토포스들` |
| subobject classifier | 부분 대상 분류자 | |
| Heyting algebra | 헤이팅 대수 | |
| Lawvere theory | 로비어 이론 | 첫 등장 시 `로비어 이론(Lawvere theory)` |
| bicategory | 이중 범주(bicategory) | |

### 2.4 인명 표기표 (Personal Name Transliteration)

본문과 감사의 글 전반에서 외국인 인명은 아래 표기로 통일합니다. (국립국어원 외래어 표기법 및 국내 수학·컴퓨터 과학 관용 표기 기준)

| 원어 인명 | 표준 한국어 표기 | 비고 |
| --- | --- | --- |
| Bartosz Milewski | 바르토시 밀레프스키 | 원저자 |
| Saunders Mac Lane | 손더스 매클레인 | 저서: *Categories for the Working Mathematician* (`맥 레인` 불가) |
| Gershom Bazerman | 거숌 베이저먼 | `거셤` 불가 |
| André van Meulebrouck | 앙드레 판 묄레브룩 | `반 뮬레브룩`, `반 뮬브룩` 불가 |
| Edward Kmett | 에드워드 크멧 | |
| Eugenio Moggi | 에우제니오 모지 | `모기` 불가 |
| William Lawvere | 윌리엄 로비어 | |
| Richard Feynman | 리처드 파인만 | |
| P. A. M. Dirac | 폴 디랙 | |
| Eric Niebler | 에릭 니블러 | |
| Andrew Sutton | 앤드루 서튼 | |
| Bjarne Stroustrup | 비야네 스트롭스트룹 | |
| Conor McBride | 코너 맥브라이드 | |
| Ralph Hinze | 랄프 힌체 | |
| Daniel W. H. James | 대니얼 W. H. 제임스 | |
| Tatsuya Hagino | 하기노 다쓰야 | |
| Stephen Wolfram | 스티븐 울프럼 | |
| Vladimir Voevodsky | 블라디미르 보예보츠키 | |
| Robert Harper | 로버트 하퍼 | |
| Dan Doel | 댄 도엘 | |
| Andrej Bauer | 안드레이 바우어 | |
| G. M. Kelly | G. M. 켈리 | |
| Gregor Samsa | 그레고르 잠자 | |

### 2.5 띄어쓰기 및 특수 용어 표기

- `자료 구조`: 항상 띄어 씁니다(`자료구조` 불가). 단, `대수적 자료형`은 관용 표현으로 유지하며, 원문이 `algebraic data structure`일 때는 `대수적 자료 구조`로 씁니다.
- `반환(半環, semiring)`: 프로그래밍의 `return`과 혼동되지 않도록 첫 등장 시 한자 `半環`을 병기합니다.

---

## 3. 파일 구성 및 챕터 앵커 규칙

모든 챕터 파일은 프로젝트 루트 디렉터리에 위치하며, 마스터 파일 `index.adoc`에서 `include::`로 포함됩니다.
교차 참조(`<<...>>`)가 장 사이에서 끊어지지 않도록 아래 **표준 앵커 ID**와 **파일명**을 반드시 따릅니다.

| 번호 | 원본 URL 슬러그 (`urls.txt`) | 대상 AsciiDoc (루트) | 챕터 앵커 ID | 챕터 헤더 형식 |
| --- | --- | --- | --- | --- |
| 00 | `category-theory-for-programmers-the-preface` | `00-preface.adoc` | `[[ch-00-preface]]` | `[preface]` + `== 서문` |
| 01 | `category-the-essence-of-composition` | `01-category-the-essence-of-composition.adoc` | `[[ch-01-category-the-essence-of-composition]]` | `== 범주: 합성의 본질` |
| 02 | `types-and-functions` | `02-types-and-functions.adoc` | `[[ch-02-types-and-functions]]` | `== 타입과 함수` |
| 03 | `categories-great-and-small` | `03-categories-great-and-small.adoc` | `[[ch-03-categories-great-and-small]]` | `== 크고 작은 범주들` |
| 04 | `kleisli-categories` | `04-kleisli-categories.adoc` | `[[ch-04-kleisli-categories]]` | `== 클라이슬리 범주` |
| 05 | `products-and-coproducts` | `05-products-and-coproducts.adoc` | `[[ch-05-products-and-coproducts]]` | `== 곱과 쌍대곱` |
| 06 | `simple-algebraic-data-types` | `06-simple-algebraic-data-types.adoc` | `[[ch-06-simple-algebraic-data-types]]` | `== 단순 대수적 자료형` |
| 07 | `functors` | `07-functors.adoc` | `[[ch-07-functors]]` | `== 함자` |
| 08 | `functoriality` | `08-functoriality.adoc` | `[[ch-08-functoriality]]` | `== 함자성` |
| 09 | `function-types` | `09-function-types.adoc` | `[[ch-09-function-types]]` | `== 함수 타입` |
| 10 | `natural-transformations` | `10-natural-transformations.adoc` | `[[ch-10-natural-transformations]]` | `== 자연 변환` |
| 11 | `category-theory-and-declarative-programming` | `11-category-theory-and-declarative-programming.adoc` | `[[ch-11-category-theory-and-declarative-programming]]` | `== 선언형 프로그래밍` |
| 12 | `limits-and-colimits` | `12-limits-and-colimits.adoc` | `[[ch-12-limits-and-colimits]]` | `== 극한과 쌍대극한` |
| 13 | `free-monoids` | `13-free-monoids.adoc` | `[[ch-13-free-monoids]]` | `== 자유 모노이드` |
| 14 | `representable-functors` | `14-representable-functors.adoc` | `[[ch-14-representable-functors]]` | `== 표현 가능 함자` |
| 15 | `the-yoneda-lemma` | `15-the-yoneda-lemma.adoc` | `[[ch-15-the-yoneda-lemma]]` | `== 요네다 보조정리` |
| 16 | `yoneda-embedding` | `16-yoneda-embedding.adoc` | `[[ch-16-yoneda-embedding]]` | `== 요네다 매장` |
| 17 | `its-all-about-morphisms` | `17-its-all-about-morphisms.adoc` | `[[ch-17-its-all-about-morphisms]]` | `== 모든 것은 사상에 관한 이야기` |
| 18 | `adjunctions` | `18-adjunctions.adoc` | `[[ch-18-adjunctions]]` | `== 수반` |
| 19 | `freeforgetful-adjunctions` | `19-free-forgetful-adjunctions.adoc` | `[[ch-19-free-forgetful-adjunctions]]` | `== 자유/망각 수반` |
| 20 | `monads-programmers-definition` | `20-monads-programmers-definition.adoc` | `[[ch-20-monads-programmers-definition]]` | `== 모나드: 프로그래머의 정의` |
| 21 | `monads-and-effects` | `21-monads-and-effects.adoc` | `[[ch-21-monads-and-effects]]` | `== 모나드와 효과` |
| 22 | `monads-categorically` | `22-monads-categorically.adoc` | `[[ch-22-monads-categorically]]` | `== 범주론으로 본 모나드` |
| 23 | `comonads` | `23-comonads.adoc` | `[[ch-23-comonads]]` | `== 코모나드` |
| 24 | `f-algebras` | `24-f-algebras.adoc` | `[[ch-24-f-algebras]]` | `== F-대수` |
| 25 | `algebras-for-monads` | `25-algebras-for-monads.adoc` | `[[ch-25-algebras-for-monads]]` | `== 모나드의 대수` |
| 26 | `ends-and-coends` | `26-ends-and-coends.adoc` | `[[ch-26-ends-and-coends]]` | `== 끝과 쌍대끝` |
| 27 | `kan-extensions` | `27-kan-extensions.adoc` | `[[ch-27-kan-extensions]]` | `== 칸 확장` |
| 28 | `enriched-categories` | `28-enriched-categories.adoc` | `[[ch-28-enriched-categories]]` | `== 풍부화된 범주` |
| 29 | `topoi` | `29-topoi.adoc` | `[[ch-29-topoi]]` | `== 토포스` |
| 30 | `lawvere-theories` | `30-lawvere-theories.adoc` | `[[ch-30-lawvere-theories]]` | `== 로비어 이론` |
| 31 | `monads-monoids-and-categories` | `31-monads-monoids-and-categories.adoc` | `[[ch-31-monads-monoids-and-categories]]` | `== 모나드, 모노이드, 그리고 범주` |

> **제외할 블로그 보일러플레이트**: 원문 블로그 상단의 `"Bartosz Milewski's Programming Cafe"`, 날짜, `"Posted by Bartosz Milewski under..."`, `"This is part N of Categories for Programmers. Previously: ... See the Table of Contents."` 안내문과 하단의 `"Share this:"`, `"Like this:"`, 댓글 영역은 책 본문에서 제외합니다. (원문 장 끝의 `Acknowledgments`는 의미 있는 감사의 말이 있을 경우 `=== 감사의 글` 또는 `[NOTE]`로 깔끔하게 수록합니다.)

---

## 4. AsciiDoc 작성 규칙

### 4.1 챕터 파일 머리말과 섹션 계층

개별 챕터 파일만 단독으로 컴파일해도 수식·이미지·교차 참조가 정상 동작하도록 모든 챕터 파일 최상단에 다음 3줄을 넣습니다.

```asciidoc
ifndef::imagesdir[:imagesdir: images]
ifndef::stem[:stem: latexmath]
ifndef::xrefstyle[:xrefstyle: short]
```

`index.adoc`에서 `:doctype: book`과 파트(`= 1부`, `= 2부`, `= 3부`)를 사용하므로 각 챕터 파일 내부의 제목 수준은 다음과 같이 맞춥니다.

- 장 제목 → `== 장 제목`
- 절 제목 → `=== 절 제목`
- 소절 제목 → `==== 소절 제목`
- 세부 제목 → `===== 세부 제목`

### 4.2 수식 (`latexmath` / `[stem]`)

`index.adoc`에 `:stem: latexmath`가 설정되어 있습니다.

- **인라인 수식**: `latexmath:[...]`를 사용합니다.
  - 예: `두 사상의 합성은 latexmath:[g \circ f]로 표기합니다.`
  - **주의 (매우 중요!)**: 인라인 수식 안에 닫는 대괄호 `]`가 포함되면(예: 함자 범주 `[\mathcal{C}, \mathcal{D}]`), AsciiDoc 매크로가 조기에 닫혀 문법이 깨집니다. 반드시 `\]`로 이스케이프하십시오!
    - 잘못된 예: `latexmath:[[\mathcal{C}, \mathcal{D}]]`
    - 올바른 예: `latexmath:[[\mathcal{C}, \mathcal{D}\]]`
- **블록(디스플레이) 수식**: `[stem]` 블록을 사용합니다.
  ```asciidoc
  [stem]
  ++++
  h \circ (g \circ f) = (h \circ g) \circ f = h \circ g \circ f
  ++++
  ```
- 원문 블로그에서 단순 텍스트나 코드 블록처럼 표기된 순수 수학 식(예: `g∘f`, `∫c p c c`, `C(a, b)`)도 출판 품질을 위해 적절한 LaTeX 수식(`latexmath:[g \circ f]`, `latexmath:[\int_c p\, c\, c]`, `latexmath:[\mathcal{C}(a, b)]`)으로 정갈하게 조판합니다.

### 4.3 코드 블록 (`[source,haskell]` / `[source,cpp]`)

- 원서에는 **Haskell**과 **C++**(일부 C, 셸 명령 포함) 코드가 함께 등장합니다. 언어에 맞는 구문 강조 속성을 반드시 지정합니다.
  - 하스켈: `[source,haskell]`
  - C++: `[source,cpp]`
  - C: `[source,c]`
  - 셸 명령: `[source,bash]`
  - 의사코드: `[source]`
- 코드 블록 예시:
  ```asciidoc
  [source,haskell]
  ----
  f :: A -> B
  g :: B -> C
  g . f :: A -> C
  ----
  ```
  ```asciidoc
  [source,cpp]
  ----
  template<class T>
  T id(T x) { return x; }
  ----
  ```
- **식별자 및 주석 번역 규칙**:
  - 함수명·타입명·타입클래스명·변수명(`fmap`, `Functor`, `Maybe`, `Either`, `optional`, `std::function`, `id`, `dimap` 등)은 **영문 그대로 유지**합니다.
  - 코드 내부의 주석(`-- ...`, `// ...`)은 독자의 이해를 돕도록 자연스러운 한국어로 번역합니다.
  - 본문에서 코드 식별자를 언급할 때는 비제약 인라인 코드 표기(```` ``fmap`` ````)를 사용합니다.

### 4.4 이미지와 그림 (`image::`)

- 모든 이미지는 `images/` 디렉터리에 저장되며, `index.adoc`에 `:imagesdir: images`가 설정되어 있습니다.
- 따라서 `image::` 지시자에는 `images/` 접두사 없이 **상대 파일명**만 적습니다.
- 각 그림에는 앵커(`[[fig-...]]`), 장별 번호 캡션(`[caption="그림 N-k. "]`), 설명 제목(`.그림 설명`)을 붙입니다(제목 앞에 `Figure 1-1:`이나 `그림 1-1:`을 중복해서 쓰지 않습니다).
  ```asciidoc
  [[fig-ch01-composition]]
  [caption="그림 1-1. "]
  .대상 A에서 B로, B에서 C로 가는 화살표와 그 합성
  image::ch01-composition.jpg[대상 A에서 B로, B에서 C로 가는 화살표와 그 합성]
  ```
- 이미지가 원문에서 단독 다이어그램이고 별도 캡션이 없더라도, 문맥에 맞는 간결하고 정확한 한국어 캡션과 대체 텍스트(alt text)를 제공합니다.

### 4.5 도전 과제 (Challenges) 및 각주 (Footnotes)

- 원문의 `Challenges` 섹션은 각 장의 마지막에 `=== 도전 과제` 절로 배치하고, 번호 목록(`1.`, `2.`, ...)으로 정리합니다.
  ```asciidoc
  === 도전 과제

  . 원하는 프로그래밍 언어로 항등 함수를 가능한 한 가장 일반적인 형태로 구현해 보십시오.
  . 두 함수를 인자로 받아 그 합성 함수를 반환하는 합성 함수를 구현해 보십시오.
  ```
- 원문의 짧은 보충 설명이나 역자 주는 AsciiDoc 각주 `footnote:[...]`를 사용합니다.
  - 역자가 독자의 이해를 돕기 위해 덧붙이는 주석은 `footnote:[역주: ...]` 형식으로 구분합니다.

### 4.6 표(Table) · 인용문(Quote) · 어드모니션(Admonition)

- **표**: AsciiDoc 표준 표 문법을 사용하며, 필요 시 앵커(`[[tbl-...]]`), `[caption="표 N-k. "]`, `.표 제목`을 붙입니다.
- **인용문**: 원문의 인용구는 `[quote, 저자, 출처]` 블록을 사용합니다.
  ```asciidoc
  [quote, 에드워드 크멧(Edward Kmett)]
  ____
  인용문 내용...
  ____
  ```
- **참고/팁 박스**: 원문에서 별도로 강조하는 보충 설명이나 참고 사항은 `[NOTE]` 또는 `[TIP]` 블록을 사용합니다.

### 4.7 교차 참조 (Cross-References)

- 다른 장 참조: `<<ch-01-category-the-essence-of-composition, 1장(범주: 합성의 본질)>>` 형식으로 통일합니다.
- 그림/표 참조: `<<fig-ch01-composition>>`, `<<tbl-ch06-algebra>>`.
- `index.adoc`에 `:xrefstyle: short`가 설정되어 있으므로 `[caption="그림 N-k. "]`이 붙은 블록을 참조하면 `그림 N-k`로 렌더링됩니다. 참조 바로 뒤에 붙는 한국어 조사(은/는, 이/가, 을/를, 과/와)는 끝자리 숫자의 받침 유무에 맞춥니다.

### 4.8 한국어 AsciiDoc 주의사항 (필독!)

1. **조사 앞에서는 반드시 비제약(Unconstrained) 강조 기호 사용**:
   - AsciiDoc에서 `*굵게*`, `_기울임_`, `` `코드` `` 같은 단일 기호는 닫는 기호 바로 뒤에 한글 조사(`은/는/이/가/을/를/의/에` 등)가 붙으면 **렌더링이 깨지고 기호가 그대로 노출**됩니다.
   - 반드시 이중 기호(`**굵게**`, `__기울임__`, ```` ``코드`` ````)를 사용하십시오!
     - 깨짐: `*함자*는`, `_사상_을`, `` `fmap` ``은
     - 정상: `**함자**는`, `__사상__을`, ```` ``fmap`` ````은
2. **인라인 수식의 `]` 이스케이프**: `latexmath:[...]` 내부의 모든 `]`는 `\]`로 적습니다.
3. **하스켈·C++ 연산자 충돌 방지**:
   - 본문에 `>>`, `<<`, `>>=`, `>=>` 등이 그대로 나오면 AsciiDoc 교차 참조 문법과 충돌할 수 있습니다. 반드시 인라인 코드(```` ``>>=`` ````)나 수식, 또는 `pass:[>>]`로 감싸십시오.
   - 본문 문장 안에 `::`(하스켈 타입 시그니처, C++ 스코프 연산자)가 맨 끝이나 공백 뒤에 나오면 정의 목록(Description List)으로 오인될 수 있으므로, 코드 표기(```` ``f :: a -> b`` ````, ```` ``std::vector`` ````)로 감싸십시오.
   - 인라인 코드 안에 이중 괄호 `((...))`가 들어가면 AsciiDoc이 가시 색인어(visible index term) 매크로로 오인해 괄호를 탈락시킬 수 있습니다. 반드시 ```` ``pass:[((a, b), a)]`` ````처럼 `pass:[...]`로 감싸십시오.
   - 중괄호 `{...}`가 AsciiDoc 속성 치환으로 오인되지 않도록 코드나 수식 안에 넣거나 필요 시 `\{`로 이스케이프합니다.
4. **블록 앞뒤 빈 줄 유지**: 제목, 문단, `[stem]`, `[source,...]`, `image::`, `[NOTE]`, 표 블록 앞뒤에는 항상 빈 줄을 한 줄 넣어 파싱 오류를 방지합니다.

---

## 5. 빌드 및 검증

번역이 끝난 뒤 저장소 루트 디렉터리에서 다음 명령으로 개별 챕터 또는 전체 도서를 검증할 수 있습니다.

```bash
# 개별 챕터 문법 검증 (경고 없이 종료 코드 0이어야 함)
asciidoctor -a imagesdir=images -a stem=latexmath -o /tmp/check.html 01-category-the-essence-of-composition.adoc

# 전체 도서 HTML 빌드
asciidoctor -o /tmp/ctfp-ko.html index.adoc

# 전체 도서 PDF 빌드 (한글 폰트 테마가 필요한 경우 별도 테마 지정)
asciidoctor-pdf -o /tmp/ctfp-ko.pdf index.adoc
```
