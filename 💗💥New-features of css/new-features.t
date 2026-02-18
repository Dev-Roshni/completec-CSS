/**********************************************************/
👉🏻In which we study about 
1):is,:has,:not,:where
2)media query range syntax
3)container queries
4)Accent-color
5)Aspect ratio
6)Scroll snap
7)CSS Nesting
8)css logical properties(inline and block)
9)Css writing mode
10):focus-visible
/************************************************************/

1.)Short & Clean Multiple Selector:
is() 
🟢Jab tum ek hi CSS property ko alag-alag selectors pe lagana chahte ho, aur code short likhna ho.
💥Kaha use hota hai?
🟢Navbar headings, form elements, multiple tag reset, etc.
💥Kaise use karein?
/* Without :is() */
h1, h2, h3 {
  color: red;
}

/* With :is() */
:is(h1, h2, h3) {
  color: red;
}
💡 Fayda: Code short, clean, easy to maintain.

2.) :has() → Jab tum parent ko style karna chaho child ke base par
💥Kab use karein?
🟢Jab tum parent container ko style karna chahte ho only agar uske andar koi specific element ho.
💥Kaha use hota hai?
🟢Cards, forms, list items, tables me conditional styling.
💥Kaise use karein?
👉🏻Example
.card:has(img) {
  border: 2px solid green;
}
💡 Matlab: Agar .card ke andar image hai → border green lagao.

3.) :not() → Jab tum specific element ko style se exclude karna chaho
💥Kab use karein?
🟢Jab tum ek group of elements ko style dena chahte ho but kuch ko exclude karna ho.
💥Kaha use hota hai?
🟢Navigation menus, tables, lists, paragraphs me.
💥Kaise use karein?
p:not(.highlight) {
  color: grey;
}
💡 Matlab: Sab <p> grey, except .highlight wale.
👉🏻Example
<p>This will be styled</p>
<p class="highlight">This will NOT be styled</p>
<p>This will be styled too</p>

🚀p:not(.highlight) {
  color: red;
}
💥Result:
💎First <p> → red color
💎Second <p class="highlight"> → red nahi hoga
💎Third <p> → red hoga

4.) :where() → Jab tum base/global style dena chaho jo easily override ho sake
💥Kab use karein?
🟢Jab tum reset ya base style likh rahe ho jisse later CSS easily change kar sake.
💥Kaha use hota hai?
🟢CSS reset, framework base styles, theme defaults.
💥Kaise use karein?
:where(h1, h2, h3) {
  margin: 0;
}
💡 Matlab: Sab headings ka margin 0 karo, aur baad me agar specific style likho to ye easily override ho jayega.
/****************************************************************************/
👉🏻css logical properties(inline and block)

1). Pehle Direction ka Rule Samjho
Logical properties direction ke according kaam karti hain.
2 cheeze hoti hain:
🟢Block direction → upar se neeche (vertical flow)
🟢Inline direction → left se right (ya right se left)

💡 Language ke hisaab se inline ka direction change ho sakta hai:
English: Left → Right
Arabic: Right → Left

💥2. Margin & Padding
Normal CSS:
margin-top: 10px;
margin-left: 20px;

💥Logical CSS:
margin-block-start: 10px;  /* Top margin */
margin-block-end: 15px;    /* Bottom margin */
margin-inline-start: 20px; /* Left margin in LTR, Right in RTL */
margin-inline-end: 25px;   /* Right margin in LTR, Left in RTL */

💥3. Width & Height
Normal CSS:
width: 200px;
height: 100px;

💥Logical CSS:
inline-size: 200px; /* Width in LTR or RTL */
block-size: 100px;  /* Height (top to bottom) */

💥4. Borders
Normal CSS:
border-left: 2px solid red;

💥Logical CSS:
border-inline-start: 2px solid red; /* Left border in LTR, Right in RTL */
border-block-start: 3px solid blue; /* Top border */

5). Text Alignment
💥Normal CSS:
text-align: left;
💥Logical css
text-align: start; /* Left in LTR, Right in RTL */
text-align: end;   /* Right in LTR, Left in RTL */

| Physical CSS      | Logical CSS         | Matlab (LTR)      |
| ----------------- | ------------------- | ----------------- |
| margin-top        | margin-block-start  | Top margin        |
| margin-bottom     | margin-block-end    | Bottom margin     |
| margin-left       | margin-inline-start | Left margin       |
| margin-right      | margin-inline-end   | Right margin      |
| width             | inline-size         | Width             |
| height            | block-size          | Height            |
| border-top        | border-block-start  | Top border        |
| border-bottom     | border-block-end    | Bottom border     |
| border-left       | border-inline-start | Left border       |
| border-right      | border-inline-end   | Right border      |
| text-align: left  | text-align: start   | Align left (LTR)  |
| text-align: right | text-align: end     | Align right (LTR) |

p {
  margin-inline-start: 20px; /* English me left margin, Arabic me right margin */
  inline-size: 300px;        /* English me width */
}
border-top/border-bottom/border-left/border-right.
border-inline:5px solid yellow;
border-block:5px solid red;
ye 4 line ke code ko 2 mai convert kar dega.
/********************Css Nesting**********************/
1. CSS Nesting kya hai?
CSS Nesting ka matlab hai ki hum ek selector ke andar doosre selectors likh sakte hain
 hierarchy ke according — bilkul waise jaise hum HTML structure banate hain.

Pehle ye feature sirf Sass, SCSS, Less me tha, lekin ab native CSS Nesting ka support 
browsers me aana shuru ho gaya hai.

👉🏻Normal CSS (without nesting)
.card {
  background: white;
  padding: 20px;
}

.card h2 {
  color: red;
}

.card p {
  color: gray;
}
👉🏻With Nesting
.card {
  background: white;
  padding: 20px;

  & h2 {
    color: red;
  }

  & p {
    color: gray;
  }
}
📌 Yahan & ka matlab hai → parent selector.
2.) Nesting ka Syntax
Native CSS me do tarike hote hain:
(A) With & (recommended)
👉🏻nav {
  background: black;

  & a {
    color: white;
  }

  & a:hover {
    color: yellow;
  }
}
Matlab:
& ko replace karo nav se
To output banega:
nav a { color: white; }
nav a:hover { color: yellow; }

👉🏻(B) Without & (but must start with a symbol like tag, class, pseudo-class)
nav {
  background: black;

  a {
    color: white;
  }

  a:hover {
    color: yellow;
  }
}
💥💥💥💥💥4.) & ka Special Use in Nesting
& ka use sirf child elements ke liye nahi, modifier classes & states banane ke liye bhi hota hai.

👉🏻Example:
.button {
  background: blue;
  color: white;

  &:hover {
    background: darkblue;
  }

  &.active {
    background: green;
  }
}
