Split ← (⊢-˜+`×¬)⊸⊔
_base ← {⌽𝕗|⌊∘÷⟜𝕗⍟(↕1+·⌊𝕗⋆⁼0.5+1⌈⊢)}
_replace_ ← { +´∘(⊢ × 10 ⋆ ⌽∘↕∘≠) (⊢ + (𝕘-𝕗) × 𝕗 = ⊢) Digits 𝕩 }
Parse ← {
 𝕊"oct": +´∘(⊢ × 10 ⋆ ⌽∘↕∘≠) 8 _base;
 𝕊"bksp": 10 ÷˜ ⊢ - 10 | ⊢;
 𝕊x: {
    '*' = ⊑x ? f ← •ParseFloat 1↓x ⋄  f× ⊢ ;
    '/' = ⊑x ? f ← •ParseFloat 1↓x ⋄ ⌊f÷˜⊢ ;
    ∨´ "->" ⍷ x ? f‿g ← '0' -˜ 0‿¯1 ⊏ x ⋄ f _replace_ g ;
    d ← •ParseFloat x ⋄ d + 10 × ⊢
  }
}
buttons ← {⊢} ∾ Parse¨ labels ← 1↓¨¯1↓¨ (' '⊸= Split ⊢) ⊑ •file.Lines "5.txt"
Apply ← ⍷∘⥊ {𝕎 𝕩}⌜
_fix ← { ⊑ (𝔽⊸ ⋈ ⊑) •_while_ (≢´) ⟨𝔽𝕩,𝕩⟩ }
p1 ← +´ buttons Apply⍟3 ⟨0⟩
p2 ← +´ (buttons ((9999≥⊢)⊸/ Apply) ⊢ ) _fix ⟨0⟩
p1‿p2
