/****All thing about background property***/

1) background-color
Kya karta hai: element ka pichla rang set karta hai.
Values: named colors, hex, rgb/a, hsl/a.
/*💫💥hue=A pure color (color baar mai right to left)
🟢Tint=A pure color with just white added(color baar mai right to left)
🟢Shade=a pure color with just black added(top se bottom)
🟢 Tone=A pure color with just grey added(diagonaly top right se left ki aur)*/

2) background-image
Kya karta hai: image/gradient ko background me lagata hai.
Values: url(...), linear-gradient(...), radial-gradient(...), repeating-linear-gradient(...), image-set(...), cross-fade(...) (support vary)

💫💫💥background-image sirf ek url() tak limited nahi hai — isme bohot saare options hote hain:
(a) url()
Ek ya multiple image URLs specify karta hai.
💎background-image: url("image1.jpg");

🟢Multiple images: (pehli upar hoti hai)
background-image: url("top-image.png"), url("bg-pattern.jpg");

🟢(b) linear-gradient()
💎Top se bottom, left se right, ya kisi bhi angle me smooth color transition.
background-image: linear-gradient(red, blue);
background-image: linear-gradient(to right, red, blue);
background-image: linear-gradient(45deg, red, yellow);

🟢(c) radial-gradient()
Circle ya ellipse shape me color transition.
background-image: radial-gradient(circle, red, yellow, green);

🟢(d) repeating-linear-gradient()
Repeat hone wala linear gradient.
background-image: repeating-radial-gradient(circle, red, yellow 10%, green 20%);

🟢3. Multiple Background Images
Tum ek element me ek se zyada background images use kar sakti ho.
💥background-image: url("stars.png"), linear-gradient(black, blue);

💥💎✨ background-image
Kaam: image/gradient ko background me lagata hai.
Values (sab kaam aayengi):
💎url("file.jpg")
💎linear-gradient(...)
💎radial-gradient(...)
💎conic-gradient(...)
💎repeating-linear-gradient(...)
💎repeating-radial-gradient(...)
💎image-set(url(... ) 1x, url(... ) 2x) (retina variants)
💎none (disable)


💫💫4). Related Background Properties (jo background-image ke saath use hote hain)
| Property                | Purpose                             | Example                                            |
| ----------------------- | ----------------------------------- | -------------------------------------------------- |
| `background-repeat`     | Image repeat kare ya nahi           | `no-repeat`, `repeat-x`, `repeat-y`, `repeat`      |
| `background-size`       | Image ka size                       | `cover`, `contain`, `100px 200px`                  |
| `background-position`   | Image kahan se start hoga           | `center`, `top`, `left 20px top 30px`              |
| `background-attachment` | Image scroll hoga ya fixed          | `scroll`, `fixed`, `local`                         |
| `background-origin`     | Kahan se background draw start hoga | `padding-box`, `border-box`, `content-box`         |
| `background-clip`       | Background kahan tak visible hoga   | `border-box`, `padding-box`, `content-box`, `text` |

💗1) background-repeat
Kaam: image repeat hogi ya nahi.
Values:
✨repeat (default), no-repeat, repeat-x, repeat-y
✨space (tiles ke beech equal gaps)
✨round (tile size auto scale so perfect fit)

.tile  { background-repeat: repeat; }
.logo  { background-repeat: no-repeat; }
.pattern { background-repeat: space; } /* no cut, gaps adjust */

2). space
👉 Images itne bar repeat hoti hain jitne fit ho sake 
without cropping, aur extra space evenly distribute ho jata hai.
body {
  background-image: url("bg.png");
  background-repeat: space;
}

3)👉 round
Image ko resize (stretch/shrink) karke itna adjust karta hai ki wo perfectly fit ho jaye bina kisi gap ke.
body {
  background-image: url("bg.png");
  background-repeat: round;
}
✨🖼️ Result: Image ka size thoda change ho jata hai, taki puri width/height me barabar fit ho jaye.

4). repeat-x repeat-y (shorthand for multiple images)
👉 Agar multiple images background me hain, toh tum har ek ke liye alag repeat define kar sakti ho.
body {
  background-image: url("bg1.png"), url("bg2.png");
  background-repeat: repeat-x, no-repeat;
}
/************************************************************/
🎨 background-repeat – Summary in Brief
1)repeat (default) →
Image x + y dono direction me bar-bar repeat hoti hai.

2)repeat-x →
Image sirf x-axis (horizontal) me repeat hoti hai.

3)repeat-y →
Image sirf y-axis (vertical) me repeat hoti hai.

4)no-repeat →
Image sirf ek hi baar dikhegi, repeat nahi hogi.

5)space →
Image ko bar-bar repeat karega jitna fit ho sake,
aur extra gap evenly distribute karega.

6)round →
Image ko stretch / shrink karke adjust karega taki wo puri tarah fit ho jaye bina gap ke.

7)Multiple images case →
Har image ke liye alag-alag repeat set kar sakte ho, like:
Example:
background-repeat: repeat-x, no-repeat;

/***************************************************************************************/
🎨 background-size
👉 Iska kaam hota hai:
Background image ko kitna bada ya chhota dikhana hai ye control karna.
Example:
background-size: value;
1)✅ Possible Values of background-size
auto (default)
🟢Image apne original size me dikhegi.
🟢Browser uske width/height ko change nahi karega.
👉🏻background-size: auto;

2)length (px, %, em, etc.)
Tum image ka exact size set kar sakte ho.
👉🏻Example:
background-size: 200px 100px;
💫Agar tum sirf ek value do:
background-size: 200px;
→ Width = 200px, aur height proportionally adjust ho jayegi.
💥percentage (%)
Parent container ke according image ki size set hoti hai.
Example:
background-size: 50% 50%;

3)💫💎cover (🔥 sabse jyada use hota hai)
💎Image ko resize karke poore container ko cover karega.
💎Aspect ratio (proportion) maintain karega.
💎Thoda sa crop ho sakta hai.
👉🏻Example
background-size: cover;

4)contain
💥Image ko container ke andar fit karega bina crop kiye.
💥Aspect ratio maintain karega.
💥Lekin agar container aur image ka ratio alag hoga to blank space (gap) aa sakta hai.
background-size: contain;

5)Multiple values (agar multiple background images ho)
Har ek ke liye size alag set kar sakte ho:
👉🏻background-size: cover, 50% 50%;
💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗
✨ Easy way to remember:

💫auto → original size
💫px / % → manually set size
💫cover → container ko pura cover kar do (crop possible)
💫contain → pura image dikhana hai, bhale gap aa jaye
💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗

🎨 background-position
👉 Iska kaam hota hai:
Background image ko container ke andar kahan dikhana hai ye decide karna.
Syntax=
background-position: x y;
💎x = horizontal position (left to right)
💎y = vertical position (top to bottom)

✅ Values of background-position

1)Keywords (easy method 👍)
💎Tum image ko keywords se easily set kar sakte ho:
💎left top → image top-left corner me
💎center center → image bilkul beech me
💎right bottom → image bottom-right corner me
👉🏻Example
background-position: center center;

2)Single keyword
🟢Agar sirf ek keyword doge, dusra default center hoga.
background-position: top;     /* = top center */
background-position: right;   /* = center right */

3)Length values (px, em, etc.)
🟢Tum exact pixels me position set kar sakte ho.
background-position: 50px 100px;

4)Percentage (%)
🟢Parent container ke according image ko position kar sakte ho.
background-position: 50% 50%;

5)Combination with multiple images
Agar tum multiple background images use karte ho to har ek ki apni position set kar sakte ho:
👉🏻Example
background-image: url("star.png"), url("moon.png");
background-position: left top, right bottom;

👉 Most used:

💫center (image center me)
💫top center (upar me)
💫bottom center (neeche me)
/*💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗*/

🎨 background-attachment
Ye property batati hai ki background image scroll karegi ya fixed rahegi jab tum page ko scroll karte ho.

🔑 Values:
1)scroll (default)
😍Background page ke sath sath move karega 
(scroll hone par image bhi upar neeche hoti hai).
Example: jaise ek wallpaper jo content ke sath slide ho raha ho.
💥background-attachment: scroll;

2)fixed
💥Background ek jagah fixed rahega, sirf upar content scroll hoga.
💥Isse parallax effect type lagta hai.
😍background-attachment: fixed;

3)local
💎Agar container ke andar scroll hai (jaise ek div ke andar scroll-bar),
to background bhi us container ke andar sath-sath scroll karega.
background-attachment: local;

👉🏻Ek line me short yaad raho:
💫scroll = content ke sath move hoga
💫fixed = ek jagah chipak jayega
💫local = container ke andar move karega
💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫💫

🌈 background-origin
Ye property decide karti hai ki background image kahan se shuru hogi (border se, padding se ya sirf content se).
background-origin (कहाँ से start hogi image?)
👉🏻Ye decide karta hai ki background image ki starting point (0,0) kahan se hogi.
🎗️background-origin: content-box; → Image content ke andar se start hogi.
🎗️background-origin: padding-box; (default) → Image padding ke andar se start hogi.
🎗️background-origin: border-box; → Image border ke andar se start hogi.

✨ Values:
1)padding-box (default)
👉 Background padding ke andar se start hoti hai.
(yaani border ke neeche nahi hoti).
💎Background image padding ke andar se start hoti hai.
💎Matlab image border ke bahar nahi jati, padding se start hoti hai.
👉🏻Example
background-origin: padding-box;

2)border-box
👉 Background border se hi start hoti hai.
(yaani border ke neeche bhi image dikh jaayegi).
🟢Background image border ke andar se start hoti hai.
🟢Matlab background border ke neeche bhi dikhega.
background-origin: border-box;


content-box
👉 Background sirf content ke andar hoti hai.
(padding area ko ignore karti hai).

💥💥Background image sirf content area ke andar se start hoti hai (padding skip kar deta hai).
💥💥Matlab padding space ke andar background nahi dikhega.
👉🏻Example
background-origin: content-box;

💡 Easy trick to remember:
🗝️border-box → image border se start hoti hai
🗝️padding-box → image padding se start hoti hai (default)
🗝️content-box → image sirf content me hoti hai

💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎💎
👉🏻Background-clip
🔹 background-clip (कहाँ तक visible hogi image?)
Ye decide karta hai ki background image ya color kitni door tak dikhega.
🗝️background-clip: content-box; → Sirf content ke andar dikhegi.
🗝️background-clip: padding-box; → Content + Padding tak dikhegi.
🗝️background-clip: border-box; (default) → Border tak dikhegi.
👉 Simple: Clip = image kahan tak chalegi.

1)Agar background-origin: content-box; →
Image content ke andar se start hogi, padding aur border ignore karegi.

2)Agar background-clip: content-box; →
Image sirf content ke andar hi dikhegi, padding/border me invisible ho jaayegi.


🔹 Values aur Example:
1)border-box (default)
👉 Background poore dibbe me bharti hai – border ke neeche tak bhi.
✅ Matlab border ke andar ka hissa bhi same background se fill hoga.

2)padding-box
👉 Background sirf padding tak bharegi, border ke neeche background nahi jayegi.
✅ Matlab border alag dikhega, background uske neeche nahi jayega.

3)content-box
👉 Background sirf content area me bharegi.
✅ Matlab padding aur border bilkul alag rahenge, unme koi background nahi aayega.

4)text (special)
👉 Background sirf text ke letters ke andar dikhega.
✅ Jaise text ke andar hi image dikh rahi ho.

💥💥💫💫
👉 Matlab ye ek scissor (कैंची) jaisa kaam karta hai jo decide karta hai ki tumhara background kitni depth tak dikhe.

.box {
  width: 300px;
  height: 200px;
  border: 20px solid black;
  padding: 30px;
  
  background-image: url("pattern.png");
  background-repeat: no-repeat;
  background-size: cover;

  /* try changing these */
  background-origin: content-box;
  background-clip: padding-box;
}

✅ Ek aur simple line:

💗Origin = “kahaan se start kare”
💗Clip = “kahaan tak chale”
