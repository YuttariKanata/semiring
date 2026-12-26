# semiring

有限半環を小さい元数から列挙・分類するための、Julia による実験用リポジトリです。

まだ探索器の実装途中です。現在は、半環の公理から演算表のうち確定している部分を埋め、深さ優先探索の骨格を作っている段階です。

## 対象とする構造

ここでは、有限集合

$$
S = \{0, 1, \ldots, n-1\}
$$

上の **単位元を持つ半環 (unital semiring)** を扱います。乗法の可換性は仮定しません。また、このプロジェクトでは $`0 \ne 1`$ とします。

採用する公理は次のとおりです。

- $`(S,+,0)`$ は可換モノイド。
- $`(S,\cdot,1)`$ はモノイド。
- 左右の分配法則が成り立つ。
- $`0`$ は乗法の吸収元である。

式で書けば、

$$
\begin{aligned}
a+0 &= 0+a = a, \\
a+b &= b+a, \\
(a+b)+c &= a+(b+c), \\
a\cdot 1 &= 1\cdot a = a, \\
a\cdot 0 &= 0\cdot a = 0, \\
(a\cdot b)\cdot c &= a\cdot(b\cdot c), \\
a\cdot(b+c) &= a\cdot b+a\cdot c, \\
(a+b)\cdot c &= a\cdot c+b\cdot c.
\end{aligned}
$$

加法の逆元や乗法の可換性は要求しません。

## 使い方

Julia REPL で読み込みます。

    include("search.jl")
    A, P = search(3)

演算表の添字は、要素 $`a,b`$ に対して次の対応です。

- **A[a + 1, b + 1]** が $`a+b`$
- **P[a + 1, b + 1]** が $`a\cdot b`$

未確定のセルには **-1** を入れています。探索器の実装は進行中です。

現状では $`0`$ と $`1`$ を異なる要素として扱うため、$`n\ge 2`$ を想定しています。

## 開発メモ

探索器の設計方針は [docs/search-design.md](docs/search-design.md) にまとめています。

## License

[MIT License](LICENSE)
