# Category-Theory-for-Programmers

---
### 🌐 Original Source & License

* **원문 저자:** [Bartosz Milewski](https://bartoszmilewski.com/)
* **원문 링크:** [Category Theory for Programmers: The Preface](https://bartoszmilewski.com/2014/10/28/category-theory-for-programmers-the-preface/)
* **라이선스:** 이 글은 [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) 라이선스에 따라 이용되었습니다.
* **변경 사항:** 원문(영어)을 한국어로 번역하였으며, 이해를 돕기 위한 소폭의 편집이 포함되었을 수 있습니다.
---

* 코드
~~~python
import os
from tqdm import tqdm
from docling.document_converter import DocumentConverter

"""
url = "https://bartoszmilewski.com/2014/10/28/category-theory-for-programmers-the-preface/"
"""

os.makedirs("results", exist_ok = True)
converter = DocumentConverter()
with open("./urls.txt", "r") as f:
    lines = f.readlines()
    
    for line in tqdm(lines):
        doc = converter.convert(line).document
        mk_doc = doc.export_to_markdown()
        mk_doc = mk_doc[:mk_doc.rfind('### Share')]
        mk_doc = mk_doc.replace('\r','')
        mk_doc = mk_doc.replace('&gt;','>')
        mk_doc = mk_doc.replace('&lt;','<')
        mk_doc = mk_doc.replace('&amp;','&')
        line = line[:-2]
        name = line[line.rfind('/') + 1:] + '.md'
        with open(os.getcwd() + '/results/' + name, "w") as ff:
            ff.write(mk_doc)

~~~
