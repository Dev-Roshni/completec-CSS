/* 1) Transition-property
2)transition-timing-function
3)transition-duration
4)transition-delay*/

🔶 1. CSS Transition Kya Hota Hai?
Jab kisi CSS property ka value change hota hai (hover, click, etc.), to us change ko smooth aur slow karne ke liye hum transition use karte hain.
💥examole of transition effect
.box {
  transition: background-color 1s;
}
.box:hover {
  background-color: blue;
}
➡ Color slowly (1 second mein) change hota hai — smooth animation.

| Property Name                | Kaam kya karta hai                    |
| ---------------------------- | ------------------------------------- |
| `transition-property`        | Konsi cheez animate hogi              |
| `transition-duration`        | Animation kitne time mein complete ho |
| `transition-timing-function` | Speed curve (slow/fast)               |
| `transition-delay`           | Kitni der baad animation start ho     |

🔸 1. transition-property
👉 Ye batata hai kaunsi property pe animation apply hogi.
💥transition-property: background-color;

✅ Common properties jo animate hoti hain:
background-color

width
height
opacity
transform
margin, padding (partially)
👉🏻
.box {
  background-color: red;
  transition-property: background-color;
}
.box:hover {
  background-color: blue;
}
✅ Tip: transition-property: all; likhne se sab animate hone lagega (careful with performance).

🔸 2. transition-duration
👉 Ye batata hai ki animation kitne time mein complete ho.
transition-duration: 0.5s; /* seconds */

🔸 3. transition-timing-function
👉 Ye batata hai animation ka speed pattern kaisa ho.

| Value            | Matlab               |
| ---------------- | -------------------- |
| `ease` (default) | Slow start & end     |
| `linear`         | Same speed           |
| `ease-in`        | Start slow, end fast |
| `ease-out`       | Start fast, end slow |
| `ease-in-out`    | Start & end slow     |

✅ Example:
.box {
  transition: width 1s ease-in;
}
Width change start hoga slow se, end hoga fast.

🔸💥✨ 4. transition-delay
👉 Kitni der baad transition start ho.
🟢transition-delay: 0.5s; /* Half second delay */

✅ Example:
.box {
  transition: background-color 1s ease 0.5s;
}
Hover karne ke 0.5 second baad color change start hoga, aur 1 second mein complete hoga.

🔶👉🏻 All in One Syntax (Shorthand):
💎💎 transition: property duration timing-function delay;

✅ Example:
transition: background-color 1s ease-in-out 0.3s;
