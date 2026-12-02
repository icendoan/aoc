sol←⟨"Day","Part 1","Part 2"⟩∾(⊢∾˘˜1+↕∘≠∘⊢)[
 d1←×´¨3‿¯3↑¨<⊑¨(⍒≠¨)⊸⊏⊐⊸⊔ •ParseFloat¨ •file.Lines "1.in"
 d2←{D←+´∘(⊢+6×0≥⊢)∘(⊢-»)⋄S←∾(¯1⌽⌽↕6)⊏⊔˜⋄D¨(⊢⋈S)"roygbv"⊐¯1↓•file.Bytes"2.in"}
]
