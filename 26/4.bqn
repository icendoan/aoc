codes←•file.Lines"4.txt"
Shape←{𝕊x: {↑‿𝕩⥊x}¨(1+↕∘≠)x}
Score← {⌊´ (0≠⊢)⊸/ (≠×(∧´1≥⊢))¨ {≠⍷(¬∊⟜ " ?")⊸/𝕩}˘⌾⍉¨ Shape 𝕩}
⟨+´Score¨ codes, Score ∾codes⟩
