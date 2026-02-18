/*🔸🔸🔸🔸 In wich We Study about Fonts properties🔸🔸🔸🔸*/
👉Font Family
👉Font size
👉Font Weight
👉Font Style
👉Font Variants
/*****For different style of fonts we use Dafont*********/

👉🏻 Property	                          What it Does	                                   Example

font-family	                             Type of font	                               font-family: Arial, sans-serif;
font-size                              	Size of text	                               font-size: 16px;
font-weight                                	Boldness	                               font-weight: bold;
font-style	                               Italic or normal                         	font-style: italic;
line-height	                                Line spacing	                             line-height: 1.5;
letter-spacing	                            Space between letters	                     letter-spacing: 2px;
word-spacing	                           Space between words	                          word-spacing: 5px;
text-transform	                             Upper/lower/capitalize                      	text-transform: uppercase;
font (shorthand)	                         All font in one line	                         font: italic bold 16px Arial;

🧱 Text-indent: Adds space at the beginning of the first line.
/*space create karta h beginning mai first line mai */

💥💫font-variant-caps: small-caps;
font-variant-numeric: oldstyle-nums;
font-variant-ligatures: common-ligatures;
font-variant-position: sub;

2. Main Sub-Properties

| Sub-Property                  | What It Does                                                          | Example                                     |
| ----------------------------- | --------------------------------------------------------------------- | ------------------------------------------- |
| **`font-variant-caps`**       | Controls **capitalization** (small-caps, all-small-caps)              | `font-variant-caps: small-caps;`            |
| **`font-variant-numeric`**    | Controls **numbers style** (like old-style numbers or lining numbers) | `font-variant-numeric: oldstyle-nums;`      |
| **`font-variant-ligatures`**  | Controls **letter combinations** like “fi” or “fl”                    | `font-variant-ligatures: common-ligatures;` |
| **`font-variant-east-asian`** | For **East Asian characters** typography                              | `font-variant-east-asian: full-width;`      |
| **`font-variant-position`**   | Moves text **up or down** (like subscript or superscript)             | `font-variant-position: super;`             |







🧱 9. letter-spacing : Controls space between letters.
✅ Use negative value (-1px) to bring letters closer.

📏 10. word-spacing : Controls space between words.
 p {
  word-spacing: 5px;
}

🪟 11. line-height : Controls space between lines.
p {
  line-height: 1.5;
}

🧱 text-shadow : Adds shadow to text. text-shadow:2px 3px 1px blue;

2px offset-x horizontally kitna aage pichhe jayega ,3px offset-y vertically kitna agge pichhe kar sakte h
1px blur-radius ;
💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗
h1 {
  text-shadow: 2px 2px 4px gray;
}
✅ Format: x-offset y-offset blur-radius color.

🧱 text-align : Aligns text inside a block.
✅ Options:
left
right
center
justify (spreads text evenly)
