# Bartosz Milewski's Programming Cafe

Category Theory, Haskell, Concurrency, C++

April 7, 2015

## Natural Transformations

Posted by Bartosz Milewski under , , ,

This is part 10 of Categories for Programmers. Previously: Function Types. See the Table of Contents.

저희는 카테고리 간의 매핑으로서 함수(functor)에 대해 논의해 드렸습니다. 함수는 하나의 카테고리를 다른 카테고리에 “내포”하는 방식으로 이해할 수 있습니다. 여러 가지 요소를 하나로 압축할 수는 있지만, 연결을 끊어 놓지는 않습니다. 함수를 통해 하나의 카테고리를 다른 카테고리 안에 모델링하는 방식으로 생각할 수 있습니다. 원본 카테고리는 대상 카테고리에 존재하는 특정 구조에 대한 모델 또는 설계도 역할을 합니다.

다양한 방식으로 한 범주를 다른 범주 안에 통합할 수 있습니다. 때로는 이들이 완전히 동일할 수도 있고, 때로는 매우 다른 방식으로 나타날 수도 있습니다. 한 가지 방법으로는 전체 원천 범주를 하나의 객체로 압축할 수 있으며, 또 다른 방법으로는 모든 객체를 다른 객체로 매핑하고 모든 모피즘(morphism)을 다른 모피즘으로 매핑할 수도 있습니다. 동일한 설계도(blueprint)는 여러 가지 다른 방식으로 구현될 수 있습니다. 자연 변환(natural transformations)은 이러한 구현들을 비교하는 데 도움을 줍니다. 자연 변환은 폰터(functor)의 본질을 보존하는 특별한 매핑입니다.

두 개의 함수식, F와 G가 범주 C와 D 사이에서 정의될 때, C 범주의 특정 객체 a에 주목하면, 각각 F a와 G a라는 두 개의 객체로 매핑됩니다. 따라서 함수식의 매핑은 F a를 G a로 매핑해야 합니다. 

F a 와 G a 는 동일한 범주 D에 속하는 객체입니다. 동일한 범주 내에서 객체 간의 매핑은 범주의 본질에 반하는 방식으로 이루어질 수 없습니다. 인위적인 연결을 만들고 싶지 않습니다. 따라서 기존의 연결, 즉 모리즘을 사용하는 것이 자연스럽습니다. 자연 변환(natural transformation)은 모리즘의 선택입니다. 즉, 모든 객체 a에 대해 F a 에서 G a 로 하나의 모리즘을 선택합니다. 만약 이 자연 변환을 α라고 한다면, 이 모리즘은 α의 a에서의 구성 요소(component)라고도 합니다.

```
αa :: F a -> G a
```

**참고:** a는 C에서 객체를 나타내고, αa는 D에서 모피즘을 나타냅니다.

만약 어떤 a에 대해 D 안에서 F a와 G a 사이에 모사(morphism)가 존재하지 않는다면, F와 G 사이에 자연 변환(natural transformation)이 존재할 수 없습니다.

물론, 함수르(functor)는 단순히 객체만을 매핑하는 것뿐 아니라, 모피즘(morphism)도 함께 매핑합니다. 그렇다면 자연 변환(natural transformation)은 이러한 매핑들과 어떻게 상호작용할까요? 결과적으로, F와 G 사이의 자연 변환에서 F f는 반드시 G f로 변환되어야 합니다. 게다가, 두 함수르에 의해 모피즘이 매핑되는 것은 자연 변환을 정의할 때 우리가 가질 수 있는 선택지를 현저하게 제한합니다. C 내의 두 객체 a와 b 사이의 모피즘 f를 생각해 봅시다. 이 모피즘은 D 내의 두 모피즘, F f와 G f로 매핑됩니다.

```
F f :: F a -> F b
G f :: G a -> G b
```

자연 변환 α는 D:에서 다이어그램을 완성하는 데 필요한 두 가지 추가적인 모피즘을 제공합니다.

```
αa :: F a -> G a
αb :: F b -> G b
```

저희는 F에서 G로 가는 두 가지 방법을 가지고 있습니다. 두 방법이 정확히 일치하도록 하기 위해서는, 어떤 f:에 대해서도 적용되는 자연 조건(naturality condition)을 적용해야 합니다.

```
G f ∘ αa = αb ∘ F f
```

자연 조건은 상당히 까다로운 요구 사항입니다. 예를 들어, 모피즘 F f가 역함수라면, 자연성은 αb를 αa의 용어로 결정합니다. 이는 αa를 f를 통해 전달합니다.

```
αb = (G f) ∘ αa ∘ (F f)-1
```

두 물체 사이에는 여러 개의 역전치(invertible) 모피즘이 존재할 경우, 모든 이러한 전이는 서로 일치해야 합니다. 일반적으로 모피즘은 역전치가 아니지만, 두 함수(functor) 사이의 자연 변환(natural transformation)의 존재는 결코 보장되지 않습니다. 따라서 자연 변환으로 연결된 함수들의 희소성(scarcity) 또는 풍부함(abundance)은 그 함수들이 작용하는 범주(category)의 구조에 대해 많은 것을 알려줄 수 있습니다. 우리는 한계를 논하고 요네다 정리(Yoneda lemma)를 설명할 때 이러한 예시들을 살펴보겠습니다.

단계별로 자연 변환 구성 요소를 살펴보면, 이는 객체를 모듈로 매핑하는 것으로 볼 수 있습니다. 자연성 조건 때문에, 이는 모듈을 통과하는 사각형으로 매핑하는 것으로도 설명할 수 있습니다. 즉, C의 각 모듈에 대해 D에는 통과하는 자연성 사각형이 하나씩 존재합니다. 

자연 변환의 이 속성은 많은 카테고리적 구성에서 매우 유용하게 활용될 수 있습니다. 특히, 종종 통로 다이어그램이 포함되는 경우가 많습니다. 적절한 함수자를 선택하면, 이러한 통로의 호환성 조건들이 많은 부분 자연성 조건으로 변환될 수 있습니다. 한계, 반한계, 조화에 이르기까지 이러한 내용을 자세히 살펴보겠습니다.

마지막으로, 자연 변환을 사용하여 폰터의 등호를 정의할 수 있습니다. 두 폰터가 자연스럽게 등장하다는 것은 거의 그들이 동일하다는 것을 의미합니다. 자연 등장은 모든 등장이 구성 요소인 자연 변환으로 정의됩니다. 

## Polymorphic Functions

프로그래밍에서 함수르(또는 좀 더 구체적으로 엔도함수)의 역할에 대해 논의했습니다. 함수르는 타입 생성자와 같이 타입을 타입으로 매핑하는 역할을 합니다. 또한 함수를 함수로 매핑하며, 이 매핑은 상위 순서 함수인 fmap(또는 transform, then, 그리고 C++에서의 유사한 것들)에 의해 구현됩니다.

자연스러운 변환을 구성하기 위해, 먼저 객체, 즉 유형 a를 시작합니다. 하나의 폰터크(functor) F는 이 유형을 F a 유형으로 매핑합니다. 또 다른 폰터크 G는 이 유형을 G a 유형으로 매핑합니다. 자연 변환 알파(alpha)의 구성 요소는 F a에서 G a로의 함수입니다. Pseudo-Haskell에서:

```
alphaa :: F a -> G a
```

자연 변환은 모든 유형 a에 대해 정의되는 다형적 함수입니다. 

```
alpha :: forall a . F a -> G a
```

Haskell에서 `forall a`는 선택 사항입니다. (실제로, `ExplicitForAll` 언어 확장 기능을 활성화해야 합니다.) 일반적으로 다음과 같이 작성하게 됩니다:

```
alpha :: F a -> G a
```

참고로, 이것은 ‘a’라는 매개변수로 파라미터화된 함수들의 집합입니다. 이는 하스케일(Haskell) 문법의 간결함을 보여주는 또 다른 예시입니다. C++에서는 이와 유사한 구조가 조금 더 장황할 것입니다:

```c++
template<class A> G<A> alpha(F<A>);
```

There is a more profound difference between Haskell’s polymorphic functions and C++ generic functions, and it’s reflected in the way these functions are implemented and type-checked. In Haskell, a polymorphic function must be defined uniformly for all types. One formula must work across all types. This is called parametric polymorphism.

C++의 경우, 기본적으로 ad hoc polymorphism을 지원합니다. 즉, 템플릿이 모든 타입에 대해 명확하게 정의될 필요가 없는 것입니다. 특정 타입에 템플릿이 작동하는지 여부는 인스턴스화 시점에 결정되며, 구체적인 타입이 타입 매개변수 대신 대체됩니다. 타입 검사는 지연되기 때문에, 안타깝게도 종종 이해하기 어려운 오류 메시지가 발생할 수 있습니다.

C++에서는 함수 오버로딩과 템플릿 특수화를 통해 동일한 함수의 다른 타입에 대한 다양한 정의를 제공하는 메커니즘이 존재합니다. Haskell에서는 타입 클래스와 타입 패밀리라는 기능으로 이러한 동일한 기능을 제공합니다.

해슬의 파라메트릭 다형성은 예상치 못한 결과를 초래합니다: 어떤 다형 함수에 대해, 다음과 같은 일이 발생할 수 있습니다: 

```
alpha :: F a -> G a
```

F와 G가 함수(functor)일 경우, 자동으로 자연 변환 조건을 만족합니다. 다음은 직관적인 카테고리 표기법으로 표현하면 다음과 같습니다 (f는 함수 f::a->b):

```
G f ∘ αa = αb ∘ F f
```

하스케일에서는 함수형 G에 대한 모피즘 f의 적용은 fmap을 사용하여 구현됩니다. 먼저 명시적인 타입 주석과 함께 가상 하스케일 코드로 작성하겠습니다:

```
fmapG f . alphaa = alphab . fmapF f
```

유감스럽게도, 타입 추론 기능 덕분에 이러한 주석은 불필요하며, 다음 방정식이 성립합니다.

```
fmap f . alpha = alpha . fmap f
```

이것은 아직 실제 하스케일이 아닙니다. 함수 평가는 코드로 표현되지 않지만, 프로그래머가 등호적 추론에서 활용할 수 있는 정체성입니다. 또는 컴파일러가 최적화를 구현하는 데 사용될 수 있습니다.

자연스러운 조건이 Haskell에서 자동화되는 이유는 “무료 정리를 위한 정리(theorems for free)”와 관련이 있습니다. 자연 변환을 정의하는 데 사용되는 매개변수 다형성은 구현에 매우 강력한 제약을 가합니다. 즉, 모든 유형에 대해 하나의 공식이 적용됩니다. 이러한 제약은 그러한 함수에 대한 등식 정리(equational theorems)로 번역됩니다. 특히, 함수 변환자(functors)를 변환하는 함수들의 경우, 무료 정리(free theorems)는 자연 조건(naturality conditions)입니다. [무료 정리(theorems for free)에 대한 자세한 내용은 제 블로그 Parametricity: Money for Nothing and Theorems for Free를 참고해 주시기 바랍니다.]

이전에서 말씀드린 대로, 하스케일의 함수형(functors)을 이해하는 한 가지 방법은 그것들을 일반화된 컨테이너로 생각하는 것입니다. 이 비유를 계속해서 발전시켜보면, 자연 변환(natural transformations)은 하나의 컨테이너 안의 내용을 다른 컨테이너로 포장하는 방법, 즉 레시피라고 할 수 있습니다. 저희는 실제로 아이템 자체를 건드리지 않습니다. 아이템을 수정하지도 않고, 새로운 아이템을 생성하지도 않습니다. 단순히 (일부) 아이템을 다른 컨테이너로 복사하거나, 여러 번 복사하여 새로운 컨테이너에 담는 것입니다. 

저희는 이러한 자연스러운 조건이, fmap을 적용하여 먼저 아이템을 수정하고 나중에 다시 포장하는 것과, 먼저 포장하고 새로운 컨테이너에서 fmap을 적용하여 아이템을 수정하는 두 가지 방식 모두 결과가 동일하다는 것을 의미합니다. 포장(repackaging)과 fmapping은 서로 독립적인 작업입니다. 마치 계란을 옮기고 다른 사람에게 끓이는 것과 같습니다.

자, 하스케일(Haskell)에서 자연스러운 변환의 몇 가지 예를 살펴보겠습니다. 첫 번째는 리스트(list) 팩터럴(factorial)과 Maybe 팩터럴 간의 변환입니다. 리스트의 첫 번째 요소를 반환하지만, 리스트가 비어있지 않을 경우에만 그렇습니다:

```
safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x:xs) = Just x
```

저희는 a라는 환경에서 다형성 함수를 사용하고 있습니다. 어떤 유형의 a에 대해서도 제한 없이 작동하기 때문에, 이는 파라메트릭 다형성의 좋은 예시입니다. 따라서 이 함수는 두 개의 펀كتور 사이의 자연스러운 변환을 나타냅니다. 저희는 이를 확인하기 위해 자연 조건(naturality condition)을 검증해 드리겠습니다.

```
fmap f . safeHead = safeHead . fmap f
```

저희는 다음과 같은 두 가지 경우를 고려해 드립니다: 빈 리스트:

```
fmap f (safeHead []) = fmap f Nothing = Nothing
```

```
safeHead (fmap f []) = safeHead [] = Nothing
```

and a non-empty list:

```
fmap f (safeHead (x:xs)) = fmap f (Just x) = Just (f x)
```

```
safeHead (fmap f (x:xs)) = safeHead (f x : fmap f xs) = Just (f x)
```

리스트에 대한 fmap 구현을 사용했습니다.

```
fmap f [] = []
fmap f (x:xs) = f x : fmap f xs
```

and for Maybe:

```
fmap f Nothing = Nothing
fmap f (Just x) = Just (f x)
```

흥미로운 경우는 한 가지 함수(functor)가 단순한 Const 함수일 때입니다. Const 함수로의 자연 변환은 반환 타입이나 인자 타입에 대해 다형성을 갖는 함수와 매우 유사하게 보입니다.

For instance, length can be thought of as a natural transformation from the list functor to the Const Int functor:

```
length :: [a] -> Const Int a
length [] = Const 0
length (x:xs) = Const (1 + unConst (length xs))
```

여기서는 `unConst`를 사용하여 `Const` 생성자를 제거하는 방법을 사용합니다.

```
unConst :: Const c a -> c
unConst (Const x) = x
```

물론, 실제로는 다음과 같이 정의됩니다: **length**

```
length :: [a] -> Int
```

이는 자연 변환이라는 사실을 효과적으로 숨기는 것입니다.

파라미터적으로 다형적인 함수를 콘스파이터(Const functor)에서 찾는 것은 다소 어렵습니다. 왜냐하면 그럴 경우 아무것도 없는 것에서 값을 생성해야 하기 때문입니다. 우리가 할 수 있는 최선은 다음과 같습니다:

```
scam :: Const Int a -> Maybe a
scam (Const x) = Nothing
```

이미 저희가 살펴본 또 다른 일반적인 함수형(functor)인 리더 함수(Reader functor)는 요네다 정리(Yoneda lemma)에서 중요한 역할을 할 것입니다. 이 함수의 정의를 새로운 타입(newtype)으로 재정의하겠습니다.

```
newtype Reader e a = Reader (e -> a)
```

두 가지 유형으로 설정되어 있지만, 두 번째 유형에서는 (공변성) 함수형적 특성을 나타냅니다.

```
instance Functor (Reader e) where  
    fmap f (Reader g) = Reader (\x -> f (g x))
```

각 유형 e에 대해, Reader e에서 어떤 다른 함수식 f로 가는 자연 변환들의 집합을 정의할 수 있습니다. 이후, 이 집합의 구성원들은 항상 f e (요네다 정리)의 요소들과 일대일 대응 관계에 있다는 것을 확인하게 됩니다.

예를 들어, ()라는 단순한 단위 유형을 생각해 보겠습니다. 이 유형에는 하나의 요소 ()가 있습니다. Reader 함수형은 어떤 유형 a를 가져와 ()->a 형태의 함수로 매핑합니다. 이러한 함수들은 집합 a에서 단일 요소를 선택하는 모든 함수입니다. 이러한 함수들의 수는 집합 a에 있는 요소 수만큼 같습니다. 이제 이 함수형에서 Maybe 함수형으로의 자연 변환을 고려해 보겠습니다.

```
alpha :: Reader () a -> Maybe a
```

이것들은 단 두 가지, 매우 명백하고 뻔한 경우들입니다.

```
dumb (Reader _) = Nothing
```

and

```
obvious (Reader g) = Just (g ())
```

g를 사용하실 때는 반드시 유닛 값(unit value)에 적용해 주셔야 합니다.

실제로, 요네다 정리에 의해 예측된 대로, 이러한 것들은 Maybe() 타입의 두 요소인 Nothing과 Just()에 해당합니다. 이후에 요네다 정리에 대해 더 자세히 설명드리겠습니다. 이것은 단지 짧은 예고였습니다.

## Beyond Naturality

두 함수형(functor) 사이의 파라메트릭하게 폴리모프틱한 함수(즉, 다양한 유형의 입력값을 처리할 수 있는 함수)는 항상 자연 변환입니다. 특히, `Const` 함수와 같은 특수한 경우도 포함됩니다. 또한, 모든 표준적인 대수적 데이터 유형(algebraic data types)은 함수형이므로, 이러한 유형들 사이의 모든 폴리모프틱 함수는 자연 변환입니다.

저희는 또한 다양한 기능 타입들을 활용할 수 있으며, 이 기능 타입들은 반환 타입에서 기능적 특성을 가지고 있습니다. 이러한 기능 타입들을 사용하여 Reader 기능형과 같은 기능형을 구축하고, 고차 함수인 자연 변환을 정의할 수 있습니다.

하지만, 함수 유형은 인자 유형에서 공변(covariant)이 아닌 반변(contravariant)입니다. 물론, 반변 함수형은 반대 카테고리에서 유래된 공변 함수형과 동치입니다. 두 반변 함수형 간의 다형(polymorphic) 함수는 하스케일 타입의 반대 카테고리에서 유래된 함수형에 적용되는 자연 변환(natural transformation)으로 남아있습니다.

이전에 살펴본 반변(contravariant) 함수형 예시를 기억하실 수도 있습니다. 

```
newtype Op r a = Op (a -> r)
```

이 함수는 a에 대해 역전보환적입니다.

```
instance Contravariant (Op r) where
    contramap f (Op g) = Op (g . f)
```

저희는 예를 들어, Op Bool에서 Op String으로 형태를 지닌 다형 함수를 작성할 수 있습니다.

```
predToStr (Op f) = Op (\x -> if f x then "T" else "F")
```

하지만 두 개의 함수형(functor)은 불변(covariant)하지 않기 때문에 Hask에서는 자연 변환(natural transformation)이 아닙니다. 하지만 두 함수형 모두 역불변(contravariant)이기 때문에 “반대” 자연성 조건(opposite naturality condition)을 만족합니다.

```
contramap f . predToStr = predToStr . contramap f
```

함수 f를 사용하실 때, fmap과는 반대로 사용해주셔야 합니다. 이는 contramap 함수의 정의에 따른 것입니다.

```
contramap :: (b -> a) -> (Op Bool a -> Op Bool b)
```

혹시 다음과 같은 종류의 생성자(type constructors)가 함수형 프로그래밍의 기능(functors)이 아닌 경우, 공변(covariant) 또는 반변(contravariant) 특성을 가지는 예시가 있으신가요?

```
a -> a
```

이것은 함수형(functor)이 아닙니다. 동일한 타입 a가 부정(contravariant) 및 긍정(covariant) 위치에서 모두 사용되기 때문입니다. 따라서 이 타입에 대해 fmap 또는 contramap을 구현할 수 없습니다. 그러므로 다음과 같은 서명(signature)을 가진 함수를 정의할 수 없습니다:

```
(a -> a) -> f a
```

어떤 함수형 변환(functor) f에 대해서는 자연 변환(natural transformation)이 될 수 없습니다. 흥미로운 점은, 이러한 경우를 다루는 ‘다이너チュラル 변환(dinatural transformation)’이라는 자연 변환의 일반화가 있다는 것입니다. 저희는 이를 ‘엔드(ends)’에 대한 논의를 통해 자세히 알아보겠습니다.

## Functor Category

자, 이제 함수르(functors) 간의 매핑, 즉 자연 변환(natural transformations)을 이해하게 되니, 함수르가 카테고리(category)를 이룬다는 질문을 하는 것은 너무나 당연합니다. 그리고 실제로 그렇습니다! 각 카테고리(category) 쌍, C와 D에 대해 하나의 카테고리가 존재합니다. 이 카테고리의 객체(object)는 C에서 D로의 함수르이고, 모피즘(morphism)은 이 함수르들 사이의 자연 변환입니다.

저희는 두 개의 자연 변환의 합성을 정의해야 하지만, 그것은 생각보다 간단합니다. 자연 변환의 구성 요소는 모리즘(morphism)이며, 저희는 모리즘을 합성하는 방법을 잘 알고 있습니다.

자, 그럼 자연 변환 α를 통해 함수식 F에서 G로 가는 것을 살펴보겠습니다. 객체 a에 대한 구성 요소는 다음과 같은 모피즘입니다: **morphism**

```
αa :: F a -> G a
```

저희는 α를 β와 함께 구성하고자 합니다. 이는 functor G에서 H로의 자연 변환이며, a에서의 β의 구성 요소는 다음과 같습니다: 
morphism:

```
βa :: G a -> H a
```

이 모리즘들은 서로 결합이 가능하며, 그 결합 역시 또 다른 모리즘입니다.

```
βa ∘ αa :: F a -> H a
```

저희는 이 모피즘을 자연 변환 β ⋅ α의 구성 요소로 활용하게 됩니다. 즉, 자연 변환 β를 α에 적용한 결과, 즉 합성된 형태를 사용하게 됩니다.

```
(β ⋅ α)a = βa ∘ αa
```

한 번 그림을 자세히 살펴보시면, 이 구성의 결과가 F에서 H로 자연스러운 변환임을 명확하게 알 수 있습니다.

```
H f ∘ (β ⋅ α)a = (β ⋅ α)b ∘ F f
```

자연 변환의 합성은 연관성을 갖습니다. 왜냐하면 그 구성 요소, 즉 정규 모피즘들이 서로의 합성과 관련이 때문입니다.

마지막으로, 각 함수식 F에 대해서는 항등 자연 변환 1F가 존재하며, 이의 구성 요소는 항등 모피라미입니다.

```
idF a :: F a -> F a
```

그렇습니다. 함수르(functor)는 카테고리를 형성합니다.

말씀드리는 대로 표기법에 대해 말씀드리겠습니다. 샌더스 맥라인의 제안에 따라, 제가 앞서 설명드린 자연 변환의 합성에는 점(dot)을 사용합니다. 다만, 자연 변환의 합성은 두 가지 방법으로 이루어질 수 있습니다. 이 방법은 보통 다이어그램에서 함수(functor)가 수직으로 쌓여 있는 형태이므로 수직 합성이라고 부릅니다. 수직 합성은 함수 범주를 정의하는 데 매우 중요합니다. 곧 수평 합성을 설명드리겠습니다.

함께 살펴보겠습니다. Fun(C, D) 또는 [C, D]로 표현되는 함자 범주입니다. 때로는 DC로 표기하기도 합니다. 마지막 표기법은 함자 범주 자체가 다른 범주 내의 함수 객체(지수)로 간주될 수 있다는 점을 시사합니다. 과연 이것이 사실일까요?

저희는 지금까지 구축해 온 추상화 계층 구조를 살펴보고 싶습니다. 저희는 먼저 범주(category)로 시작했는데, 이는 객체와 모피즘(morphism)의 집합입니다. 이러한 범주 자체(혹은 엄밀히 말하면 객체로서 집합을 이루는 작은 범주)는 더 높은 수준의 범주인 Cat의 객체이기도 합니다. Cat의 모피즘은 폰 CT(functor)입니다. Cat(C, D)는 C와 D라는 두 범주 사이의 폰 CT(functor)들의 집합입니다.

[C, D]라는 함수적 범주(functor category)는 두 개의 범주 사이의 함수들을 포함하는 집합이기도 합니다. 여기서 함수들은 자연 변환(natural transformations)을 포함한 모서리(morphism)로 간주됩니다. 이 범주의 객체(object)는 Cat(C, D)의 구성원과 동일합니다. 더 나아가, 함수적 범주는 범주이므로, 자체적으로 Cat의 객체가 됩니다. 특히, 두 개의 작은 범주 사이의 함수적 범주는 자체적으로 작다는 점을 알게 됩니다. 또한, 범주 내의 Hom-set과 동일한 범주 내의 객체 사이에는 밀접한 관계가 존재합니다. 이는 마지막 섹션에서 살펴본 지수 객체(exponential object)와 정확히 같은 상황입니다. 이제 Cat에서 이 후자의 객체를 어떻게 구성할 수 있는지 살펴보겠습니다.

저희는 기억하실 대로라면, 지수(exponential)를 구성하기 위해서는 먼저 곱(product)를 정의해야 합니다. Cat에서는 이것이 비교적 쉽다는 것을 알게 됩니다. 왜냐하면 작은 범주(category)는 집합(set)의 객체(object)들의 모임이고, 집합의 카테시안 곱(Cartesian product)를 정의하는 방법을 이미 알고 있기 때문입니다. 따라서 C × D와 같은 제품 범주(product category)에 속하는 객체(c, d)는 C에서 하나와 D에서 하나로 이루어진 쌍(pair)이며, 유사하게 두 쌍(pair) (c, d)와 (c', d') 사이의 모피즘(morphism)은 모피즘의 쌍(pair) (f, g)로 정의됩니다. 여기서 f :: c -> c' 와 g :: d -> d' 입니다. 이러한 모피즘 쌍(pair)는 구성(compose)이 성분별로 이루어지며, 항상 정체성 쌍(identity pair)가 존재합니다. 이 긴 이야기를 요약하자면, Cat은 카테시안 닫힌 범주(Cartesian closed category)의 완전한 형태이며, C와 D의 쌍의 모든 범주에 대해 지수 객체(exponential object) DC가 존재합니다. 그리고 Cat에서 “객체”라는 말은 범주(category)를 의미하므로, DC는 범주이며, 이는 C와 D 사이의 함수 범주(functor category)와 동일하게 식별될 수 있습니다.

## 2-Categories

먼저 이 점을 명확히 해 드린 후, Cat에 대해 좀 더 자세히 살펴보겠습니다. 정의에 따르면, Cat의 모든 Hom-set은 함수 집합입니다. 하지만, 저희가 살펴본 바와 같이, 두 객체 사이의 함수들은 단순히 집합 이상의 풍부한 구조를 가지고 있습니다. 이들은 자연 변환을 모사(morphisms)로 하는 범주를 형성합니다. 따라서, 함수들은 Cat에서 모사(morphisms)로 간주되므로, 자연 변환 역시 모사(morphisms) 사이에서 작용합니다.

저희는 이 보다 더 풍부한 구조를 통해, 객체와 모피즘(1-morphism이라고도 불리는) 외에 2-morphism이 존재한다는 것을 보여드리고자 합니다. 2-morphism은 두 개의 모피즘 사이를 연결하는 것으로, 이는 카테고리의 일반화된 형태입니다.

2-범주로 Cat을 바라볼 경우 다음과 같은 요소들이 존재합니다.

- 객체(Objects): (작은) 범주
- 1-모리즘(1-morphisms): 범주 사이의 펀ctor
- 2-모리즘(2-morphisms): 펀ctor 간의 자연 변환(natural transformations)

두 범주 C와 D 사이의 Hom-set 대신, DC라는 함수 범주가 있습니다. 우리는 일반적인 함수 범주 간의 함수 합성(functor composition)을 사용합니다. 즉, ED에서 DC로 가는 함수 F와 EC로 가는 함수 G를 합성하여 G ∘ F를 얻습니다. 또한, 각 Hom-범주 내에서는 자연 변환(natural transformation)의 수직 합성(vertical composition)도 가능합니다. 즉, 2-모리즘(2-morphism)을 사용하여 수직 합성을 수행할 수 있습니다.

두 가지 구성 요소를 2가지 범주로 나누었을 때, 다음과 같은 질문이 제기됩니다. 이 두 구성 요소들은 서로 어떻게 상호 작용하는 걸까요?

저희는 **범분류(functor)** 두 개를 선택하게 됩니다. 또는, **1-모피즘(1-morphism)** 두 개를 선택하게 됩니다.

```
F :: C -> D
G :: D -> E
```

그리고 그 구성 요소들입니다.

```
G ∘ F :: C -> E
```

저희는 두 가지 자연 변환, α와 β를 가지고 있습니다. 이 변환들은 각각 F와 G라는 함수형 변환에 작용합니다.

```
α :: F -> F'
β :: G -> G'
```

이 쌍에는 수직 합성(vertical composition)을 적용할 수 없는 점을 알아주시기 바랍니다. 왜냐하면 α의 대상과 β의 원천이 서로 다르기 때문입니다. 실제로 이들은 D C와 E D라는 두 가지 다른 함수자 범주(functor category)의 구성원입니다. 하지만 F’와 G’라는 함수자들은 대상과 원천이 서로 일치하므로, 이들끼리 합성(compose)할 수 있습니다. 즉, F’의 대상이 G’의 원천과 같기 때문입니다. 즉, D라는 범주입니다. 따라서 G’∘F’와 G ∘ F의 관계는 무엇일까요?

저희가 α와 β를 활용할 수 있다면, G ∘ F에서 G’ ∘ F’로 가는 자연 변환을 정의할 수 있을까요? 먼저 그 구성 과정을 간략하게 설명드리겠습니다. 

물론, 일반적으로 C에서 객체 a로 시작합니다. 이 객체의 이미지는 D에서 F a와 F'a 두 객체로 나뉘게 됩니다. 또한, 이 두 객체를 연결하는 모리즘(morphism)이 존재합니다.

```
αa :: F a -> F'a
```

D에서 E로 전환될 때, 이 두 개의 객체가 더욱 4개의 객체로 분리됩니다.

```
G (F a), G'(F a), G (F'a), G'(F'a)
```

저희는 또한 자연 변환 β의 두 구성 요소로 이루어진 사변형(square)을 네 가지 제공해 드립니다.

```
βF a :: G (F a) -> G'(F a)
βF'a :: G (F'a) -> G'(F'a)
```

다른 두 이미지는 두 기능(functors) 아래에서 αa의 이미지입니다. 즉, 기능(functors)이 모사(morphisms)를 매핑하는 경우에 해당합니다.

```
G αa :: G (F a) -> G (F'a)
G'αa :: G'(F a) -> G'(F'a)
```

저희는 상당히 많은 모리즘을 다루고 있습니다. 저희의 목표는 G(F a)에서 G'(F'a)로 향하는 모리즘을 찾는 것입니다. 이는 자연 변환을 연결하는 두 개의 함수형 G ∘ F와 G’ ∘ F’의 구성 요소에 대한 후보로서, 두 가지 경로를 선택할 수 있다는 점을 말씀드립니다.

```
G'αa ∘ βF a
βF'a ∘ G αa
```

저희에게 다행히도 그들은 같고, 저희가 만든 정사각형이 β의 자연성 정사각형이라는 것을 알게 되었습니다.

저희는 G ∘ F에서 G’ ∘ F’로의 자연 변환의 구성 요소를 새로 정의했습니다. 충분한 인내심만 있다면 이 변환에 대한 자연성을 증명하는 과정은 비교적 간단합니다.

저희는 이를 수평 합성(horizontal composition)이라고 부릅니다.

```
β ∘ α :: G ∘ F -> G'∘ F'
```

다시 한번 말씀드리자면, 맥 라인(Mac Lane)의 설명을 따르듯이 작은 원표시를 수평적인 결합(horizontal composition)을 나타내기 위해 사용하지만, 때로는 그 자리에 별표표시로도 만날 수 있습니다.

다음은 명확한 지침입니다. 컴포지션이 있을 때마다, 반드시 해당하는 범주를 찾아보셔야 합니다. 자연 변환의 수직 컴포지션은 이미 범주 이론의 일부로 존재하지만, 수평 컴포지션은 어떤 범주에 속하는지 궁금하실 텐데요. 저희는 고객님께 가장 적합한 정보를 제공하기 위해 최선을 다하고 있습니다.

이 문제를 해결하는 방법은 ‘고양이’를 한쪽으로 살짝 보시는 것입니다. 자연 변환을 함수자 간의 화살표로 보는 것이 아니라, 범주 간의 화살표로 생각해야 합니다. 자연 변환은 두 범주를 연결하며, 이 범주는 함수자에 의해 연결됩니다. 이를 통해 두 범주를 연결하는 것을 상상해 볼 수 있습니다. 

저희는 먼저 ‘Cat’의 범주 C와 D라는 두 가지 객체에 집중하겠습니다. C에서 D로 연결되는 함수형(functor)들 사이를 왕복하는 자연 변환(natural transformation)들의 집합이 있습니다. 이러한 자연 변환들은 C에서 D로 향하는 새로운 화살표(arrow)라고 생각하시면 됩니다. 마찬가지로, D에서 E로 연결되는 함수형들 사이를 왕복하는 자연 변환들도 존재하며, 이를 D에서 E로 향하는 새로운 화살표로 취급할 수 있습니다. 수평 합성(horizontal composition)은 이러한 화살표들의 합성입니다.

저희는 C에서 C로 이어지는 정체성 화살표도 제공하고 있습니다. 이는 C 위에서 정체 함수를 자기 자신으로 매핑하는 정체 자연 변환입니다. 여기서 주목할 점은 수평 합성의 정체는 수직 합성의 정체와 같지만, 그 반은 아닙니다.

마지막으로, 두 작품은 상호성 법칙을 만족합니다.

```
(β' ⋅ α') ∘ (β ⋅ α) = (β' ∘ β) ⋅ (α' ∘ α)
```

저희는 샌더스 맥라인의 말을 인용하여 말씀드리겠습니다. 독자님께서 이 사실을 증명하는 데 필요한 명확한 다이어그램을 직접 적어보며 즐거움을 느끼실 수 있을 것입니다.

혹시 미래에 도움이 될 만한 추가적인 표기법이 하나 더 있습니다. 이 새로운 ‘고양이’ 해석 방식에서는 객체 간 이동을 두 가지 방법으로 할 수 있습니다. 바로 함수형(functor)을 사용하거나 자연 변환(natural transformation)을 사용하는 것입니다. 다만, 함수형 화살표(arrow)를 특별한 종류의 자연 변환으로 재해석할 수 있습니다. 즉, 이 함수형에 작용하는 항등 자연 변환(identity natural transformation)을 보게 될 것입니다.

```
F ∘ α
```

여기 F는 D에서 E로 가는 함수(functor)이고, α는 C에서 D로 가는 두 개의 함수(functor) 사이의 자연 변환(natural transformation)입니다. 함수(functor)와 자연 변환(natural transformation)을 합성(compose)할 수 없기 때문에, α 이후의 항등 함수(identity natural transformation) 1F의 수평 합성(horizontal composition)으로 해석됩니다.

Similarly:

```
α ∘ F
```

1F 이후, α의 수평 구성입니다.

## Conclusion

첫 부분의 내용은 이것으로 마치겠습니다. 저희는 기본적인 카테고리 이론의 어휘를 익히셨습니다. 객체와 카테고리는 명사로, 모리즘, 폰 CT, 자연 변환은 동사로 생각하실 수 있습니다. 모리즘은 객체를 연결하고, 폰 CT는 카테고리를 연결하며, 자연 변환은 폰 CT를 연결합니다.

저희는 또한, 한 단계의 추상화 수준에서 보이는 행동이 다음 단계에서는 객체로 나타나는 현상을 관찰했습니다. 여러 개의 모리즘(morphism)들이 함수 객체로 변환되는 것입니다. 이러한 객체는 다른 모리즘의 소스(source) 또는 타겟(target)이 될 수 있습니다. 이것이 고차 함수(higher order functions)의 핵심 아이디어입니다.

저희는 함수형(functor)이 객체를 객체로 매핑한다는 점을 활용하여, 이를 타입 생성자(type constructor) 또는 매개변수화된 타입으로 사용하실 수 있습니다. 또한, 함수형은 모피즘(morphism)도 매핑하므로, 고차 함수(higher-order function)라고도 불립니다 – fmap. 상수(Const), 곱(product), 합(coproduct)와 같이 간단한 함수형은 다양한 연립 데이터 타입(algebraic data types)을 생성하는 데 활용될 수 있습니다.

함께 살펴보면, 함수터는 함수터 범주 내의 객체로 간주될 수 있습니다. 따라서 함수터는 자연 변환의 소스와 대상이 됩니다. 자연 변환은 특수한 유형의 다형적 함수입니다. 

## Challenges

- Define a natural transformation from the Maybe functor to the list functor. Prove the naturality condition for it.
- Define at least two different natural transformations between Reader () and the list functor. How many different lists of () are there?
- Continue the previous exercise with Reader Bool and Maybe.
- Show that horizontal composition of natural transformation satisfies the naturality condition (hint: use components). It’s a good exercise in diagram chasing.
- Write a short essay about how you may enjoy writing down the evident diagrams needed to prove the interchange law.
- Create a few test cases for the opposite naturality condition of transformations between different Op functors. Here’s one choice:
op :: Op Bool Int
op = Op (\x -> x > 0)
and
f :: String -> Int
f x = read x

Next: Declarative Programming.

## Acknowledgments

I’d like to thank Gershom Bazerman for checking my math and logic, and André van Meulebrouck, who has been volunteering his editing help.

Follow @BartoszMilewski

