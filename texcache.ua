# texture cache (unused)

DPI ← ⊢R~GetWindowScaleDPI

CircleTex ← (
  # grayscale+alpha feathered radial gradient
  ⊸(□ ♭⍉⊟255 ×255 ¯-⟜×÷2⟜(♭˙⊞(√+∩°√)-1×2÷-1⟜⇡))
  R~LoadTextureFromImage {⊙⟜⟜(1 2 ◌)} # 2=PixelFormatUncompressedGrayAlpha
) ×DPI

~App {
  TexCache ← map[][]
}

# ? function args
CachedTex! ← ⍜(⊓∘App~TexCache)(⍣⊸get(⊃(⋅∘)insert⟜^))
FreeTex    ← ⍜App~TexCache(map[][] ◌) # ≡R~UnloadTexture♭₂)

# ? R Ctrs Colors App
DrawCircles ← ≡R~DrawTextureEx ¤ ⊙⊃(-|0|⨪DPI) ˜∩∘ ⟜⍜⊙⋅⋅∘(CachedTex!CircleTex)⁅↥2

#

⨬()FreeTex R~IsWindowResized
