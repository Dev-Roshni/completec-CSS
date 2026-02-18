1️⃣ Perspective ka basic matlab
Imagine tum ek photo click kar rahe ho 📸
💎Agar camera door hai → cheezein flat lagengi.
💎Agar camera paas hai → cheezein 3D lagengi, depth dikh rahi hogi.
CSS perspective bhi yehi kaam karta hai — screen (tumhari aankh) aur object ke beech ka distance decide karta hai, jab tum 3D transform (rotateX, rotateY, translateZ) use karte ho.

2️⃣ Perspective kab use hota hai?
Perspective tab use hota hai jab tum element ko 3D me transform kar rahe ho:

💎rotateX (up-down tilt)
💎rotateY (left-right tilt)
💎translateZ (zoom in/out)
💎rotate3d
Agar tum sirf 2D transforms (rotate, scale, translateX/Y) use kar rahe ho to perspective ka koi effect nahi hoga.

3️⃣ Perspective kaise apply hota hai?
Method 1: perspective property (Parent par)
🟢Parent element pe lagate ho
🟢Uske andar ke elements par effect aata hai
.scene {
  perspective: 800px;
}
👉🏻Rule: Small value = zyada depth, big value = kam depth.
Example: perspective: 300px; → strong 3D effect
Example: perspective: 1500px; → light 3D effect

🚀Method 2: transform: perspective(...) (Direct element par)
🟢Direct element ke transform me lagate ho
🟢Sirf usi element par effect hota hai
.box {
  transform: perspective(800px) rotateY(45deg);
}
Ye kam use hota hai, mostly parent property hi prefer hoti hai because multiple elements par ek saath effect chahiye hota hai.

✨💥💥4️⃣ Perspective ke related important properties
(a) perspective-origin
Soch lo tum ek object ko dekh rahe ho —
🟢Agar camera center me hai → object seedha dikhega.
🟢Agar camera left side me hai → object tilted lagne lagega.
🟢Agar camera upar me hai → lagta hai jaise tum upar se dekh rahe ho.

2️⃣ Ye kab use hota hai?
Jab tum 3D animation ya transform bana rahe ho aur tum chahte ho ki depth ka direction change ho.
Example:
🟢Tum card flip bana rahe ho, lekin tum chahte ho ki wo left se flip ho, na ki center se.
🟢Tum ek cube rotate kar rahe ho aur tum chahte ho ki wo top se perspective le.
3️⃣ Syntax & Values
perspective-origin: <x-position> <y-position>;
💎X-position: left, center, right, %, px
💎Y-position: top, center, bottom, %, px

perspective-origin: left center;   /* camera left side par */
perspective-origin: right top;     /* camera upar-right me */
perspective-origin: 20% 80%;       /* custom position */

4️⃣ Parent ya Child par lagana chahiye?
💎Always parent par lagta hai — wahi element jis par perspective property lagayi hai.
💎Ye sirf perspective ke sath kaam karta hai, 
aur perspective hamesha parent par hota hai, child par nahi (except transform: perspective() case, jo alag hota hai).
👉🏻Example=
.scene {
  perspective: 800px;
  perspective-origin: left center; /* 👈 Parent par lagana */
}
.box {
  transform: rotateY(45deg);
}
Yaha .scene parent hai, .box child.


(b) transform-style
2 values:
🟢flat (default) → Children ke transforms flatten ho jate hain (3D depth khatam)
🟢preserve-3d → Children apni 3D positioning preserve rakhte hain
🟢Mostly tum ye parent element par use karte ho jo 3D children contain karta hai.
 💥💥💫💫⚠️ Important:
💫transform-style sirf un parents pe kaam karta hai jinpe transform applied hai ya transform hone wale hain.
💫Perspective bhi parent ya uske upar ke ancestor pe hota hai (taaki 3D effect dikhe).


(c) backface-visibility
🟢Jab element 180deg rotate hota hai, to uska backside visible hota hai by default.
🟢backface-visibility: hidden; lagane se backside invisible ho jata hai.
🟢Card flip effect me ye must hai.
👉🏻Example
.face {
  backface-visibility: hidden;
}

6️⃣ Jab tumhe perspective use karna chahiye
🟢Jab tum 3D rotate kar rahe ho (rotateX, rotateY, translateZ)
🟢Jab tum card flip effect banana chahte ho
🟢Jab tum elements ko space me depth ke saath arrange karna chahte ho (3D gallery, carousel, cube, etc.)

| Property                   | Use                              |
| -------------------------- | -------------------------------- |
| `perspective`              | Camera distance decide karta hai |
| `perspective-origin`       | Camera ka angle/position         |
| `transform-style`          | Children ka 3D preserve ya flat  |
| `backface-visibility`      | Back side hide/show              |
| `transform: perspective()` | Sirf ek element par perspective  |
