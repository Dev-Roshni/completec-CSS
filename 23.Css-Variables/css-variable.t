1️⃣ CSS Variable kya hota hai?
CSS Variable ek custom property hoti hai jisme hum value store karte hain, taaki usse baar-baar likhne ki zaroorat na pade.
Ye ek tarah ka reusable storage box hai jo CSS me banate ho.

Syntax:
--variable-name: value;
🚀Example:
👉🏻:root {
  --main-color: crimson;
  --font-size: 18px;
}

2️⃣ Variable banane ka rule
🔴Variable ka naam hamesha -- (double hyphen) se start hota hai.
🔴Variable ko kisi selector ke andar declare karte ho.
🔴Scope matter karta hai.

3️⃣ Variable ka use kaise karte hain?
CSS me variable ko use karne ke liye var() function lagate ho.

p {
  color: var(--main-color);
  font-size: var(--font-size);
}

4️⃣ Scope (Global vs Local Variables)
Global Variable
🔴Sabhi jagah accessible.
🔴Usually :root selector me banate hain.
:root {
  --main-color: teal;
}
👉🏻Example
h1 {
  color: var(--main-color); /* yaha use ho sakta h */
}

7️⃣ Kab & Kyu use karte hain?
✅ Use when:
1)Repeated Values — Jaise ek hi color, font-size ya spacing multiple jagah use ho.

2)Theme Switching — Light/Dark mode toggle karna.

3)Dynamic Styles — JS ke through style change karna.

4)Maintainability — Large project me easy updates.

