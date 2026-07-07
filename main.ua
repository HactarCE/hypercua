# Experimental!
R ~ "git: github.com/uiua-lang/rayua/"

# padding
Pad ← 1.5

R~SetConfigFlags R~ConfigFlags~WindowResizable
R~InitWindow 640 480 "Flat Uiuacube"
R~SetTargetFPS 60

~App {}

MainLoop ← (
  R~ClearBackground R~Color~Black
  R~BeginDrawing

  N ← 3
  D ← 4

  I ← ♭₂⇡▽D (+2 N) # all integer positions (sticker candidates)
  S ← ▽⊸(⍜⍉(=1/+∊[0 +N1])) I

  # projection
  Px ← /+× (↙D ♭⍉˜⊟0 ⁿ ⇡⌈÷2D +3N)
  Py ← /+× (↙D ♭⍉⊟0 ⁿ ⇡⌈÷2D +3N)

  # total width of puzzle display
  XY₀ ← -Pad ⊟ ⊃Px Py ▽[-2D 2][1 0]
  XY₁ ← +Pad ⊟ ⊃Px Py ▽[-2D 2][N +1N]
  WH ← -XY₀ XY₁

  T ← [0 0] [R~GetScreenWidth R~GetScreenHeight] # target rect
  Sc ← /↧ ÷WH -T                                 # scale
  Ctr ← ÷2 +T                                    # center

  # RS ← × Sc WH
  # R~DrawRectangleLines -÷2RS Ctr RS R~Color~Red

  CircleCenters ← ≡(+Ctr ×[Sc ¯Sc] -÷2WH -XY₀) comptime(⍉⊟≡⊃Px Py S)
  CircleScales ← ↯ [⧻ CircleCenters 2]
  CircleColors ← comptime(≡(
      ⍣(⍩⍣(
          # positive sticker colors
          ⍩R~Color~Red°0
        | ⍩R~Color~White°1
        | ⍩R~Color~Green°2
        | ⍩R~Color~Pink°3
        | R~Color~Magenta
        )˜⨂(+1N)°D
        # negative sticker colors
      | ⍩R~Color~Orange°0
      | ⍩R~Color~Yellow°1
      | ⍩R~Color~Blue°2
      | ⍩R~Color~Purple°3
      | R~Color~Magenta
      )⊸˜⨂0
    ) S)

  ≡R~DrawCircle CircleCenters ÷2Sc CircleColors

  R~EndDrawing
)

App
⍢MainLoop(¬R~WindowShouldClose)
R~CloseWindow
