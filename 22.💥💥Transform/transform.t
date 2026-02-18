 /* 🔧 CSS transform Property */
 🔍 Kya hota hai transform?
transform ek CSS property hai jo kisi HTML element ka size, position, shape ya angle bina layout change kiye modify karne ke kaam aata hai.
👉🏻Iska matlab: Aap element ko rotate, move, scale, skew kar sakte ho visually — bina actual position badle.

🧱 Common Transform Functions (Matlab uske types)
1)✅ 1. translate() → Move karne ke liye
transform: translate(50px, 100px);
🧠 Iska matlab:
Element ko x-axis (50px right) aur y-axis (100px down) move karo.
📌 Kab use karein?
Jab aapko element ko kisi direction mein slide/move karna ho — jaise animation mein.
👉 Shortcuts:
🟢translateX(50px) → sirf x-axis
🟢translateY(100px) → sirf y-axis

✅ 2). scale() → Size bada/chhota karne ke liye

| Value    | Effect                                 |
| -------- | -------------------------------------- |
| `1`      | Original size (no change)              |
| `> 1`    | Size badhta hai (zoom in)              |
| `< 1`    | Size chhota hota hai (zoom out)        |
| `0`      | Element invisible ho jata hai (size 0) |
| Negative | Flip + scale hota hai (advanced use)   |

🎯 Variants
1)Uniform Scaling (dono axis same):
💎transform: scale(1.5);
➡ Width & height dono 1.5x ho jayenge.

2)Non-uniform Scaling (x aur y alag):
🟢transform: scale(2, 0.5);
➡ Width 2x, height half ho jayega.

3)Single Axis Scaling:
👉🏻transform: scaleX(2); /* sirf width badhegi */
transform: scaleY(0.5); /* sirf height ghathegi */

/*💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗*/

✅ 3). rotate() → Ghumane ke liye
angle = kitna ghumana hai aur kis direction me ghumana hai
Units:
🦀deg = degrees (sabse common)
🦀Positive value → clockwise
🦀Negative value → anti-clockwise
5️⃣ Rotation ka Center — transform-origin
By default, rotation element ke center se hota hai.
Lekin aap yeh decide kar sakte ho ki rotation kahan se start ho.
💎💎transform-origin: top left; /* top-left corner se rotate karega */
transform: rotate(45deg);
/**use to ki rotation kis corner se hoga top left,top right, bottom left , bottom right etc*/

6️⃣ 2D vs 3D Rotation
2D Rotation → normal flat rotation
💥transform: rotate(45deg);  /* center se ghoomta hai */
🚀3D Rotation → X, Y, Z axis pe ghumana
💥rotateX() → horizontal line ke around ghoomta hai (upar-niche flip hota hai)
transform: rotateX(60deg);

💥rotateY() → vertical line ke around ghoomta hai (left-right flip hota hai)
transform: rotateY(180deg);

💥rotateZ() → same as normal rotate
transform: rotateZ(45deg);

/*💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗💗*/
/💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥*/
✅ 4). skew() → Tilting (tedha karna) ke liye
💎Example
2️⃣ Syntax (formula)
transform: skew(x-angle, y-angle);
🟢x-angle → horizontal direction me tilt karta hai.
🟢y-angle → vertical direction me tilt karta hai.
🟢Agar sirf ek value doge, wo sirf x-axis me skew karega.

transform: skew(30deg, 10deg);
🧠 Iska matlab:
💥Element x-axis pe 30°, y-axis pe 10° tilt ho jayega.
📌 Kab use karein?
Stylish or funky designs banane ke liye, ya text ko thoda angle dene ke liye.
👉 Shortcuts:
skewX(30deg)
skewY(10deg)
/*💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥💥*/

✅ 5). matrix() → Sab kuch ek hi line mein (Advanced)
💎Example
transform: matrix(a, b, c, d, e, f);
🧠 Ye ek advanced function hai jo translate, scale, rotate, skew sab combine karta hai — but generally beginners isko avoid karte hain.

💥💥💥💥⏱️ Transition ke saath use karke animation ka feel de sakte ho

button {
  transition: transform 0.3s ease;
}

button:hover {
  transform: scale(1.1) rotate(5deg);
}

✨✨✨🎨 Multiple Transforms Ek Saath
transform: translate(20px, 30px) scale(1.2) rotate(15deg);
🧠 Ye sab ek saath ho sakta hai — order matter karta hai!






