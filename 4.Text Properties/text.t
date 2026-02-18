/*💥✨💎Text properties in CSS  */
📝 1). Text Alignment
💎Property: text-align
💎Aligns text inside its container.
Values:
⭕left → text goes left
⭕right → text goes right
⭕center → text in center
⭕justify → text spreads evenly (like in books/newspapers)

📝2). Text Decoration
💎Property: text-decoration
💎Adds/removes lines from text.
Values:
⭕none → no line
⭕underline → line under text
⭕overline → line above text
⭕line-through → cut line in middle

📝 3). Text Transform
💎Property: text-transform
💎Changes capitalization style of text.
Values:
⭕uppercase → ALL LETTERS CAPITAL
⭕lowercase → all letters small
⭕capitalize → First Letter Capital

📝 4). Text Indent
💎Property: text-indent
💎Gives space at the start of the first line.
p {
  text-indent: 50px;
}

📝 5). Letter Spacing
⭕Property: letter-spacing
⭕Controls space between letters.
h1 {
  letter-spacing: 5px;
}

6)📝 7. Word Spacing
⭕Property: word-spacing
⭕Controls space between words.
p {
  word-spacing: 10px;
}

📝 7). Line Height
⭕Property: line-height
⭕Controls gap between lines of text.
p {
  line-height: 2; /* double spacing */
}

📝 8). Text Shadow

💎Property: text-shadow
💎Adds shadow effect to text.
Syntax: text-shadow: x-offset y-offset blur color;
h1 {
  text-shadow: 2px 2px 5px gray;
}
/********************************White-Space**********************************************/
💥💥9)white-space
Ye property decide karti hai ki extra spaces aur 
line breaks (enter/\n) text me kaise handle honge.

1.) normal (default)
👉 Extra spaces ignore ho jate hain (sirf 1 space count hota hai).
👉 Text wrap ho sakta hai (container ke andar fit ho jayega).

2.) white-space: nowrap;
👉 Extra spaces collapse ho jaate hain.
👉 Text wrap nahi hota — sab ek hi line me rahta hai. Agar box chhota hai to text
bahar nikal jaayega.

<div style="white-space: nowrap; border:1px solid; width:200px;">
Hello       World
This   is   a test
</div>

💎Hello World This is a test
(Sab ek hi line me hai, overflow hoke box ke bahar nikal jaayega)

3.) white-space: pre;
👉 Spaces aur line breaks exactly preserve hote hain.
👉 Text bilkul waise hi dikhai deta hai jaise tumne likha hai.
⭕Spaces preserve hote hain (jitne diye utne dikhte hain).
⭕Line breaks (enter/\n) bhi preserve hote hain.
⭕Wrapping disable ho jaata hai → text box ke bahar nikal jaata hai.
<div style="white-space: pre; border:1px solid; width:200px;">
Hello       World
This   is   a test
</div>
/*💫Output*/
Hello       World
This   is   a test
(Spaces aur line breaks dono preserve ho gaye)

4.) white-space: pre-wrap;
👉 Spaces aur line breaks preserve hote hain.
👉 Agar box me jagah kam ho gayi to text wrap ho jaayega.
💥Wrapping allow hota hai → agar box chhota hai, to text next line me shift ho jaayega.

<div style="white-space: pre-wrap; border:1px solid; width:200px;">
Hello       World
This   is   a test
</div>
/*💫Output*/
Hello       World
This   is   a test
(Aur agar box chhota ho gaya → text next line me wrap ho jaayega)

5.) white-space: pre-line;
👉 Line breaks preserve hote hain.
👉 Lekin extra spaces collapse ho jaate hain.
<div style="white-space: pre-line; border:1px solid; width:200px;">
Hello       World
This   is   a test
</div>
/*💫Output*/
Hello World
This is a test
(Line break preserve raha, par multiple spaces sirf ek space ban gaye)
/************************Overflow**********************************/
🌟 overflow
Ye property decide karti hai ki jab content container se bahar nikal jaye to kya karna hai.
Values:
1)visible (default)
→ Text bahar nikal jayega, cut nahi hoga.
div {
  overflow: visible;
}
}
2)hidden
→ Jo text bahar hai, wo cut ho jayega (dikhai nahi dega).
div {
  overflow: hidden;
}

3)scroll
→ Container me scroll bar aa jayega chahe zarurat ho ya na ho.
div {
  overflow: scroll;
}

4)auto
→ Scroll bar sirf tabhi aayega jab content bahar nikal jaye.
div {
  overflow: auto;
}
/*******************************Wrapping*****************************************************/
💫Wrapping ka matlab hai lambi line ya lamba word container me kaise fit hoga.

💎(a) word-wrap / overflow-wrap
(Modern CSS me overflow-wrap use hota hai, but dono same hi kaam karte hain)

📦normal → Lamba word container se bahar nikal jayega (cut hoga).
📦break-word → Lamba word container ke andar hi break kar diya jayega.
p {
  overflow-wrap: break-word;
}
👉 Example:
Text: helloooooooooooooooooooooworld
💥normal → bahar nikal jayega
💥break-word → word toot jayega
hello
ooooooooooooooo
world

💫🗝️(b) text-overflow
Ye property tab kaam karti hai jab text cut ho raha ho (with overflow: hidden ya white-space: nowrap).
Values:
🎗️clip → text bas cut ho jata hai.
🎗️ellipsis → end me ... show hota hai.
p {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
🌟 Important Rule:
text-overflow tab tak kaam nahi karega jab tak tum ye 3 conditions saath me use nahi karte:
1.✅ white-space: nowrap; → text ek line me ho (wrap off).
2.✅ overflow: hidden; → extra text container ke andar hi cut ho.
3.✅ Fixed width (jaise width:200px;) → taaki browser ko pata chale ki box ke bahar text ja raha hai.
Tabhi text-overflow: clip; ya text-overflow: ellipsis; kaam karega.

/**************************************Short notes******************************************************************/

🔹 1. text-indent
⭕Paragraph ki first line ke start me space deta hai.
p { text-indent: 50px; }

💎2.white-space
⭕Decide karta hai ki spaces aur line breaks kaise treat honge.
normal | nowrap | pre | pre-wrap | pre-line
p { white-space: nowrap; }

💎3. text-overflow
⭕Overflowed text kaise dikhana hai.
clip (cut kar do) | ellipsis (...)
p {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

💎4) overflow-wrap (ya word-wrap)
⭕Lambe words ko break karke fit karna hai ya nahi.
normal | break-word
p { overflow-wrap: break-word; }

💎5)vertical-align
⭕Text ya inline element ko vertically align karta hai.
top | middle | bottom | baseline
span { vertical-align: middle; }

💎6). writing-mode
Text ko kis direction me likhna hai (horizontal/vertical).
horizontal-tb | vertical-rl | vertical-lr

✅ Quick Memory
✨Look of text → color, text-shadow
✨Position of text → text-align, vertical-align, writing-mode, direction
✨Spacing of text → text-indent, letter-spacing, word-spacing, line-height, white-space
✨Transformations → text-transform, text-decoration, text-overflow, overflow-wrap

7)11. direction
💥Text ka direction decide karta hai.
⭕ltr (left to right) | rtl (right to left)
p { direction: rtl; }
