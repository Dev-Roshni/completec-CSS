👉🏻Specificity kya hoti hai?
Specificity ek score (points) hota hai jo browser use karta hai decide karne ke liye: “agar same element par multiple CSS rules lag rahe hain, toh kaun si property jeetegi?”
Jitna selector “zyada specific”, utne zyada points → wahi rule win karega.

👉🏻Specificity score kaise count hota hai?
Think of it like 4-digit score: (a, b, c, d)

🟢a = Inline styles (style="" attribute in HTML)
🟢b = IDs (#id)
🟢c = Classes, Attributes, Pseudo-classes (.class, [type="text"], :hover, :focus, :nth-child, etc.)
🟢d = Type/Tag selectors & Pseudo-elements (div, h1, ::before, ::after)
Higher digit pehle compare hota hai. For example, (0,1,0,0) > (0,0,99,0)
Quick points table (yaad rakhne layak):
/******************************************************/
1)*(universal-selector)
2)Element/pseudo element
3)class or pseudo-class
4)inline style
5)id
5)!important 
/**********************************************************/
👉🏻The level of Specificity-CSS
💥💥  Levels of Specificity (Power Levels)
1)Inline Styles (Sabse powerful)
Jo HTML tag me style="" likha hota hai.
👉🏻Example
<p style="color:red">Hello</p>
👉 Isko beat karna mushkil, sirf !important se beat hota hai.

2)ID Selector
# se start hota hai.
👉🏻Example:
#title { color:blue }
👉 Ye second most powerful hai. Agar ID hai, toh class ya tag ko easily hara dega.

3)Class, Attribute, Pseudo-class
🟢Class: .name
🟢Attribute: [type="text"]
🟢Pseudo-class: :hover, :focus
Example:
.text { color:green }
[type="text"] { border:1px solid }
a:hover { color:red }
👉 Ye level ID se kam powerful hai.

4)Element / Tag Selector & Pseudo-elements

🟢HTML tag ka naam: div, p, h1
🟢Pseudo-elements: ::before, ::after
👉🏻Example:
p { color:purple }
h1::after { content: "!" }
👉 Sabse low power yahi hota hai.

💥💥Power ka Order (Highest → Lowest)
1)Inline style
2)ID selector
3)Class / Attribute / Pseudo-class
4)Tag / Pseudo-element

👉🏻Rule:
🟢Zyada powerful selector wins (Inline > ID > Class > Tag).
🟢Agar power same hai → jo CSS me last likha hai woh jeetega.

👉🏻Example
p { color: red }          /* Level 4: Tag */
.text { color: blue }     /* Level 3: Class */
#para { color: green }    /* Level 2: ID */
👉 Winner: Green (ID selector sabse powerful).

💥💥Special Case — !important
!important lagane se wo rule sabko beat karega (chahe level kam ho).
Example:
p { color: red !important }
#para { color: green }
👉 Winner: Red (kyunki !important lag gaya).
