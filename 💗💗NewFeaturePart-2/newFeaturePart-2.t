👉🏻Css writing mode
1. What is writing-mode?
It’s a CSS property that decides how text flows on your page —
whether it goes left to right, top to bottom, or even vertically.

2)Syntax
💥writing-mode: horizontal-tb | vertical-rl | vertical-lr;

👉🏻You can use:
🟢horizontal-tb → Horizontal, Top to Bottom (default for English)
🟢vertical-rl → Vertical, Right to Left (used in Chinese/Japanese)
🟢vertical-lr → Vertical, Left to Right (rare)
(Some browsers also support sideways-rl and sideways-lr)

3). How it changes your text
👉🏻Example
p {
  writing-mode: vertical-rl;
}
Now your paragraph will be written vertically, starting from the right side of the container and going downwards.

