/*💖💖💖💖💖 Unit In Css💗💗💗💗💗💗💗💗*/

💎🎗️absolute unit

🟦 1. px (Pixels) — Bilkul fix size
📦.Ye screen ke dots hote hain.
📦.Jitna bolo utna milega — na zyada, na kam.

👉 Iska matlab: Box ka width exactly 100 dots hoga.
💫Use: fine borders, icon sizes, hairline details.
💫Avoid for: font-size (accessibility/zoom issues).

💥🔹 px kab use karna chahiye? ✅
⭕Hairline details / thin things
⭕Jaise: border thickness, outline, shadows.
🗝️Example
.box { border: 1px solid black; }
.btn { box-shadow: 0 2px 6px rgba(0,0,0,.2); }

💥🔹 px kab avoid karna chahiye? ❌
Font-size ke liye
💎Agar font-size: 16px; set kiya aur user ne apne browser ka zoom 125% kiya → text scale nahi hoga as expected (accessibility issue).
💎Better: rem ya em use karo → text user settings ke according scale karega.

💎🎗️Relative unit

🔹🎗️ em kya hai?
⭕em ek relative unit hai.
⭕1em = parent element ke font-size ke barabar.
⭕Agar parent ka font-size 16px hai → 1em = 16px.
⭕Agar parent ka font-size 20px hai → 1em = 20px.
👉 Matlab: em size inherit karta hai parent se.

🎗️💎 Kab use kare ✅
1)Child element ko parent ke hisaab se scale karna ho
⭕Agar ek card ka text bada hai, to uske andar button bhi proportionally bada ho jaye.
🗝️Example
.card {
  font-size: 18px;
}
.card button {
  font-size: 1.2em; /* 18px * 1.2 = 21.6px */
}

2)Spacing ko text ke saath flexible banana ho
⭕Jaise padding/margin jo text-size ke saath grow/shrink ho.
p {
  font-size: 16px;
  padding: 1em; /* padding = 16px */
}
💫Ab agar font-size ko 30px kar diya → 1em = 30px → padding bhi 30px.
💫Matlab spacing text ke size ke hisaab se badh gaya.
👉 Isse text aur spacing dono ek sath responsive ho jate hain.

🔹🎗️ rem kya hota hai?
👉 rem ka matlab hai “root em”.
🟢Ye root element (html) ke font-size ke basis par calculate hota hai.
🟢Root element by default hota hai:
html {
  font-size: 16px;  /* Default browser ka hota hai 16px */
}
Toh
1rem = 16px (agar root font-size 16px hai).
2rem = 32px.
0.5rem = 8px.
💥💥hum html ka bhi font size apne according set kar sakte h like this
html {
  font-size: 16px;
}

p {
  font-size: 1rem;   /* = 16px */
  padding: 2rem;     /* = 32px */
}

❌ Avoid karo jab:

🟢Tumhe text ke sath spacing ko proportionally grow/shrink karna ho (uske liye em better hai).
🟢Tumhe kisi ek element ke liye exact parent ke size ke hisaab se adjustment chahiye (waha em).

💎🎗️ vw aur vh kya hote hain?
👉 Ye viewport units hain.
⭕Viewport = Browser ka visible screen area (jitna screen user ko dikh raha hai).
⭕1vw = viewport ki width ka 1%
⭕1vh = viewport ki height ka 1%

🔹💎 Example calculation
Agar user ke screen ki size:
🔴Width = 1200px
🔴Height = 800px
👉 To
1vw = 12px (1200px ka 1%)
50vw = 600px (half screen width)
100vw = 1200px (full screen width)
1vh = 8px (800px ka 1%)
50vh = 400px (half screen height)
100vh = 800px (full screen height)

1)1. Full Screen Sections / Hero Banner
.hero {
  width: 100vw;   /* screen ki full width */
  height: 100vh;  /* screen ki full height */
}
👉 Landing page ya hero section ke liye best.

2)2. Responsive Typography
h1 {
  font-size: 5vw; /* screen ke width ke hisaab se text size badhega/chhota hoga */
}
👉 Useful jab tum chaho ki text screen ke sath scale ho.

3)3. Dynamic Spacing
.section {
  padding: 5vh;   /* screen height ke hisaab se spacing */
}

/*💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥*/

⭕💥 vmin aur vmax kya hote hain?
Ye bhi viewport based units hote hain, bilkul vw aur vh ki tarah.
But difference ye hai ki ye minimum ya maximum value choose karte hain:
🟢1vmin = viewport ke width aur height me se jo chhoti value hai uska 1%
🟢1vmax = viewport ke width aur height me se jo badi value hai uska 1%

💎 Kab use hota hai?
✅ vmin (chhoti value pick karta hai)
🟢Useful jab tum chahte ho ki element chhoti side ke hisaab se adjust ho
🟢Mostly circle, square, ya centered text banate waqt

.box {
  width: 50vmin;   /* square jo screen ke chhote side ke hisaab se adjust hoga */
  height: 50vmin;
  background: lightblue;
}

✅ vmax (badi value pick karta hai)
🟢Useful jab tum chahte ho ki element badi side ke hisaab se adjust ho
🟢Zyada background ya large section banane ke liye

.text {
  font-size: 10vmax;  /* font hamesha badi side ke hisaab se badega */
}

🔹💎💫 Kab Use Kare aur Kab Avoid Kare?
✅ Use karo jab:
🟢Tumhe chhoti ya badi side ke hisaab se element responsive banana ho.
🟢Square / Circle shapes chahiye jo always screen ke andar fit ho.
🟢Typography ko flexible aur bold banana ho.

❌ Avoid karo jab:

🟢Tumhe chhote devices par readability control karni hai (kabhi text bahut tiny ya bahut bada ho jata hai).
🟢Exact fixed spacing/layout chahiye.

💎% kya hai?
💫% relative unit hai.
💫Matlab ye hamesha kisi parent element ke size ke hisaab se kaam karta hai.
💫Agar parent chhota ya bada hoga → child bhi automatically adjust ho jayega.

🔹🗝️ Simple Example (Width ke liye)
.parent {
  width: 400px;
}

.child {
  width: 50%; /* 50% of parent = 200px */
}
🔴Parent = 400px → Child = 50% = 200px
🔴Agar parent 500px ho jaye → Child = 250px automatically
🔴Matlab responsive behavior.

🔹💎 Height me %
.parent {
  height: 400px;
}

.child {
  height: 50%; /* 50% of parent height = 200px */
}

💥🎗️🔹 Padding aur Margin me %
.box {
  width: 200px;
  padding: 10%;  /* 10% of parent width = 20px */
  margin: 5%;    /* 5% of parent width = 10px */
}

🔹💎 Font-size me %
.parent {
  font-size: 20px;
}

.child {
  font-size: 50%; /* 50% of parent font-size = 10px */
}
⭕% font-size = parent font-size ke relative
⭕Lekin usually text ke liye rem ya em better hai


💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫
| Unit     | Kya hai? (Simple)                                 | Kab Use Kare? ✅                                | Kab Avoid Kare? ❌                                        | Notes / Tip                                     |
| -------- | ------------------------------------------------- | ---------------------------------------------- | -------------------------------------------------------- | ----------------------------------------------- |
| **px**   | Pixel, fixed size                                 | Borders, shadows, icons, exact spacing         | Font-size, responsive width/height                       | Absolute unit, screen-independent               |
| **em**   | Relative to parent font-size                      | Buttons, padding/margin proportional to text   | Nested font-size (compounding problem), global font-size | Text ke saath spacing scale karne ke liye best  |
| **rem**  | Relative to root (`html`) font-size               | Font-size, spacing, consistent design system   | Text ke sath proportional grow (use em instead)          | Predictable, safe, responsive                   |
| **vw**   | 1% of viewport width                              | Full width sections, fluid text                | Exact spacing control                                    | Responsive width-based scaling                  |
| **vh**   | 1% of viewport height                             | Full height sections, hero banners             | Mobile 100vh (address bar issue), exact spacing          | Responsive height-based scaling                 |
| **vmin** | 1% of smaller side of viewport                    | Perfect squares, responsive shapes             | Very large elements, unpredictable text                  | Chhoti side ke hisaab se adjust karta hai       |
| **vmax** | 1% of larger side of viewport                     | Large sections, fluid typography               | Small screens me text bahut bada ho sakta hai            | Badi side ke hisaab se adjust karta hai         |
| **%**    | Relative to parent (width, height, spacing, font) | Fluid layouts, spacing, background positioning | Height without defined parent, exact spacing             | Parent ke size ke hisaab se auto-scale hota hai |








