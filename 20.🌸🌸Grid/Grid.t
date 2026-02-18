💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥
grid-template-columns: 2fr max-content repeat(2, 1fr);
Matlab: Grid mein 4 columns banenge.
grid-template-columns: 
    2fr             ➝ 1st column
    max-content     ➝ 2nd column
    repeat(2, 1fr)  ➝ 3rd & 4th column
    
Unka size kya hoga? Wo depend karega in values pe:
🔹 Step-by-step Breakdown:
✅ 1️⃣ 2fr
📌 Meaning:
👉🏻Ye first column hai.
👉🏻fr ka matlab hota hai fractional unit of remaining space.
👉🏻2fr = ye column available (bacha hua) space ka 2 part lega.
🧠 Example:
Agar 1fr 1fr hota to dono columns equal hote (50%-50%).
Agar 2fr 1fr hota to 1st column 66%, second 33%.
✅ 2️⃣ max-content
📌 Meaning:
👉🏻Ye second column hai.
👉🏻max-content ka matlab hai:
👉🏻Column itna bada hoga jitna content ko maximum space chahiye.
✅ 3️⃣ repeat(2, 1fr)
📌 Meaning:
👉🏻Yeh shorthand hai: 1fr 1fr
👉🏻Matlab: 2 columns banenge, dono ka width equal hoga.
👉🏻Har ek 1fr lega — yani remaining space ko equal divide karenge.


💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥

1). CSS Grid kya hai?
1. CSS Grid Basics .
CSS Grid ek 2D layout system hai, jisme tum rows aur columns dono banake content arrange kar sakte ho.
🟢Flexbox mainly 1D hota hai (ya to row ya column).
🟢Grid dono handle karta hai (row + column ek saath).

2. Important Terms
🚀Grid Container → Parent element jisme tum display: grid; lagate ho.
🚀Grid Items → Grid container ke direct children.

✨syntx
.container {
  display: grid; /* yeh batata hai: yeh ek grid hai */
}
👉🏻Ab ye boxes grid ke andar hain, lekin abhi unka layout default hai (left se right).

3. Columns aur rows define karna
🟢Yeh define karta hai ki kitne columns ya rows honge aur unka size kya hoga.
👉🏻.container {
  display: grid;
  grid-template-columns: 100px 200px auto;
  grid-template-rows: 50px 100px;
}
💥💥Values: px, %, auto, fr (fraction)
.container {
  display: grid;
  grid-template-columns: 100px 200px auto; /* 3 columns */
  grid-template-rows: 50px 100px;          /* 2 rows */
}
📌 Use case: Jab tum exact size ke columns/rows banana chahte ho.

but always we prefer
/* grid-template-columns: 100px 100px ; ye walla property use nahi kar ke hum
   fr walla property use karenge so that extra space jo occur ho raha hai after row and 
   column difined karne ke baad bhi vo sahi ho jaye available space bhi occupied ho jaye  */
  👇 grid-template-columns: 1fr 1fr 1fr; three time 1fr likhne ke bjaye hum
  ye likhna jayda prefer karte hai repeat

👉🏻4. repeat()
🚀🚀 grid-template-columns: repeat(3, 1fr); /* 3 equal columns */
  grid-template-rows: repeat(3, 100px);  /* 3 rows, 100px each */
📌 Use case: Jab tumko ek hi pattern repeat karna ho.


5)🌟✨Flexible size: fr (fraction)
✨✨🚀🚀💗💗fr means “fraction of available space”.

🟢grid-template-columns: 1fr 2fr; hum column ko aise bhi defined kar sakte hai
💎Yeh do column banata hai — doosra column pehle se double wide hoga, space ko divide karke.

6)gap / column-gap / row-gap
Items ke beech ka gap set karta hai.
👉🏻container {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px; /* row + column gap */
}
📌✨ Kab use kare?
Jab grid items ke beech spacing chahiye bina margin use kiye.

7). auto keyword
Kya karta hai?
Column/row ka size content ke size ke hisaab se adjust hota hai.

Example:
grid-template-columns: auto 1fr auto;
📌 Use case: Jab tum chahte ho ki ek column content ke size ke hisaab se ho.

8) Grid Gaps & Flow Control
 gap / row-gap / column-gap
Kya karta hai?
Grid items ke beech space banata hai.
👉🏻Example:
gap: 20px; /* both row & column */
row-gap: 10px;
column-gap: 15px;
📌 Use case: Clean spacing without margins.

9). grid-auto-rows / grid-auto-columns
Kya karta hai?
Jo extra rows/columns ban rahe hain unka default size set karta hai.
👉🏻Example:
🟢grid-auto-rows: 100px;
🟢grid-auto-columns: 200px;

8. grid-auto-flow
Kya karta hai?
Decide karta hai items ka fill direction:

🟢row (default) → row by row fill hota hai
🟢column → column by column fill hota hai
🟢row dense / column dense → gaps fill karta hai
Example:
grid-auto-flow: column dense;
📌 Use case: Jab tumko filling order change karna ho ya empty spots fill karne ho.


9)Alignment Properties

💥💥. justify-items / align-items (Cell ke andar)
🔴justify-items → Horizontal alignment har cell ke andar
🔴align-items → Vertical alignment har cell ke andar
🔴Values: start | end | center | stretch
🦀Example
justify-items: center;
align-items: start;
📌 Use case: Jab tum chahte ho ki har cell ka content ek style me align ho.

10. justify-content / align-content (Pure grid ka alignment)
🔴justify-content → Horizontal alignment poore grid ka container me
🔴align-content → Vertical alignment poore grid ka container me
Example:
💎justify-content: space-between;
💎align-content: center;
📌 Use case: Jab grid ka size container se chhota ho aur tum usko move karna chaho.

11). grid-column / grid-row
🔴Kya karta hai?
🔴Item ko grid lines ke beech span karata hai position ko change karta h.
Example:
.item1 {
  grid-column: 1 / 3; /* column 1 se column 3 tak */
  grid-row: 1 / 2;
}
/*grid ka position change karne ke liye*/
 /* grid-row-start: 2;
   grid-row-end: 3; hum isko ek line mai bhi likh sakte h 
   grid-row: 2/3; uper walle dono ko humne ek line mai likh diya*/
grid-column-start: 2;
    grid-column-end: 3;

📌 Use case: Jab tumko ek item ko multiple columns/rows me stretch karna ho.

12). grid-column-start / grid-column-end / grid-row-start / grid-row-end
Detailed control for placement.
Example:
.item1 {
  grid-column-start: 2;
  grid-column-end: 4;
}

13). justify-self / align-self (Single item ke liye)
 📌 "Self" ka matlab: sirf ek individual item ka alignment.
🔴justify-self → Horizontal alignment ek item ke liye
🔴align-self → Vertical alignment ek item ke liye
👉🏻👉🏻this propertyused on children

✨✨Situation	                                Property	                  Kya Kare?               	  Example
Tumhe kisi ek item ko grid cell               justify-self                 	Horizontal move          	Button ko right side chipkana
ke left/right me align karna hai	   
Tumhe kisi ek item ko grid cell ke            align-self                    Vertical move	            Text ko vertically center me lana
top/bottom me align karna hai		

Example:
.item2 {
  justify-self: end;
  align-self: center;
}
📌 Use case: Jab ek specific item ka alignment alag karna ho.

/*********Explicit aur implicit grid**************************/
🔷 1. Explicit Grid Kya Hai? (Jo tum khud define karte ho)
🦀Definition:
👉🏻💥Explicit grid vo grid hai jo tum directly define karte ho grid-template-columns aur grid-template-rows se.
Yani tum bolte ho: “Mere layout mein itne columns aur itne rows chahiye, aur inka size ye hai.”

👉🏻.container {
  display: grid;
  grid-template-columns: 100px 200px 1fr; /* 3 columns */
  grid-template-rows: 50px 150px;          /* 2 rows */
}
Iska matlab:
🟢Columns: first 100px, second 200px, third flexible (1fr)
🟢Rows: first 50px, second 150px
Yeh jo structure tumne explicitly likha — wahi explicit grid hai.

🔶 2. Implicit Grid Kya Hai? (Jo browser automatically banata hai)
💎Definition:
Implicit grid vo grid hai jo browser tab banata hai jab tumare grid items explicitly define kiye gaye rows/columns ke bahar chale jaate hain.
Yani agar items zyada aayein aur tumne sirf kuch rows/columns define kiye hain, to baki ke liye browser automatically new rows/columns bana deta hai — ye implicit grid hota hai.
Example:
<div class="container">
  <div class="item">1</div>
  <div class="item">2</div>
  <div class="item">3</div>
  <div class="item">4</div>
  <div class="item">5</div> <!-- extra -->
</div>

.container {
  display: grid;
  grid-template-columns: repeat(2, 1fr); /* 2 columns defined explicitly */
  grid-template-rows: 100px;              /* 1 row defined explicitly */
  gap: 10px;
}
Yahan:

💎Tumne explicitly 2 columns + 1 row diya.

💎Tumhare 5 items hain → first row me 2 items, second row me 2 items, third row me 1 item.

💎Second aur third row ko browser automatically bana raha hai — ye implicit rows hain.

 3). Implicit Grid Ko Control Kaise Karte Hain?
 (A) grid-auto-rows / grid-auto-columns
 
Jab implicit rows/columns bante hain, to unka size default hota hai auto. Tum ise set karke control kar sakte ho.
.container {
  display: grid;
  grid-template-columns: 100px 100px;
  grid-auto-rows: 80px; /* jo extra rows banenge, unki height 80px hogi */
}
🟢Agar tumne zyada items dalein aur extra row/ch column ban jaaye, to wo 80px ka hoga (instead of content-size).

🔷 min-content & max-content – Kya hota hai?
👉🏻Ye dono CSS size keywords hain jo kisi element ke content ke basis pe uska size decide karte hain.
Zyada use CSS Grid ya Flexbox ke context me hota hai, lekin normal width ya height ke sath bhi kaam karte hain.

Keyword                                    	Meaning (Simple Words)
min-content                               	Minimum size jitni content ko wrap karke adjust kiya ja sake (content ki squeezing)
max-content                                	Maximum size jitni content bina wrap hue full stretch ho (content ki full width)

🔶 📘 1. min-content – (Wrap karke chhoti ban jao)
📌 Meaning:
Element itna chhota ho jaye jitna possible ho, lekin content wrap ho kar bhi visible rahe.
.item {
  width: min-content;
}
Result:
💎Text wrap hoke ek chhoti si box bana lega

💎Jitna chhota size me content aajaye without overflow, utna size le lega

💎Text wrap ho jayega multiple lines me

📕 2. max-content – (Jitna chahe lamba ho jao)
📌 Meaning:
💗Element itna bada ho jaye jitna content ko wrap na karna pade.
Yani content ki full width le lo.
✅ Example:
.item {
  width: max-content;
}
💡Result:
💎Element wrap nahi karega

💎Box itna lamba ho jaayega jitna content ko ek hi line me fit kar sake

💎Agar screen chhoti ho to scroll aa sakta hai
/*************************************************/
🔶 1. grid-template-columns ke saath kaise use karte hain?
✅ Example:
.grid {
  display: grid;
  grid-template-columns: min-content max-content 1fr;
}
📌 Explanation:
💎1st column: jitna chhota ho sake utna (text wrap karega)
💎2nd column: jitna lamba ho sake utna (text wrap nahi karega)
💎3rd column: jo space bachega woh le lega (1fr)

💥💥💥💥💥grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
| Part                 | Meaning                                                                  |
| -------------------- | ------------------------------------------------------------------------ |
| `repeat()`           | Repeat multiple columns                                                  |
| `auto-fit`           | Jitne columns fit ho sake screen me, utne banao                          |
| `minmax(200px, 1fr)` | Har column ka **min 200px** ho, lekin agar space mile to **1fr** (equal) |

💡 Difference: auto-fit vs auto-fill
| Keyword     | Meaning                       |
| ----------- | ----------------------------- |
| `auto-fit`  | Empty grid spaces collapse    |
| `auto-fill` | Empty columns remain reserved |

✅ Final Summary
To make a responsive grid using minmax():
👉🏻grid-template-columns: repeat(auto-fit, minmax(MIN_WIDTH, MAX_WIDTH));
Example:

👉🏻grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
🔹 Badi screen → zyada items ek line me
🔹 Chhoti screen → kam items
🔹 Each item ka min width fix

