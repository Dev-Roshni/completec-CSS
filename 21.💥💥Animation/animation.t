💥💥CSS Animation ka matlab
CSS animation ka kaam hota hai ek element ka style time ke saath change karna — jaise chalna, hilna, fade hona, color change, size badalna, etc.
👉🏻Animation banane ke liye 2 cheezein chahiye:
🟢@keyframes — yahaan hum step-by-step batate hain ki animation kaise chalegi.
🟢Animation properties — jo element par lagake batate hain ki ye animation kab, kitni der, kitni baar chalegi.

1️⃣ @keyframes — animation ka script
Yahaan aap batate ho animation ke starting aur ending point.
@keyframes meraAnimation {
  from { opacity: 0; }     /* start me element invisible hoga */
  to   { opacity: 1; }     /* end me element visible ho jayega */
}
👉🏻@keyframes chalna {
  0%   { transform: translateX(0); }       /* shuru me wahi */
  50%  { transform: translateX(100px); }   /* aadhe raste pe 100px right */
  100% { transform: translateX(0); }       /* phir wapas */
}

👉🏻| Property                      | Kya kaam hai                                         | Example                         |
| ----------------------------- | -------------------------------------------------------| -------------------------------- |
| **animation-name**            | Kaunse `@keyframes` ka naam use karna hai              | `animation-name: meraAnimation;` |
| **animation-duration**        | Kitni der me 1 baar chalega(s ya ms)                   | `animation-duration: 2s;`        |   
| **animation-timing-function** | Speed ka curve (slow-fast-slow, steady, etc.)          | `ease`, `linear`, `ease-in`      |
| **animation-delay**           | Animation start karne se pehle kitna wait kare.        |   (s / ms)  `1s`                 |
| **animation-iteration-count** | Kitni baar chale, Kitni baar animation repeat kare.    | `1`, `3`, `infinite`             |
| **animation-direction**       | Direction normal, reverse, ya alternate                | `alternate` (aage-piche)         |
| **animation-fill-mode**       | Animation ke baad style rahe ya na rahe                |  both`forwards` + backward       |              |
| **animation-play-state**      | Pause ya play                                          | `paused` / `running`             |

💥✨important properties
**animation-direction**
🟢Ye property decide karti hai ki animation har baar kis direction me chalegi — normal, reverse, ya back-and-forth.
Values & Meaning
1) normal (default)
💎Animation hamesha start se end tak chalegi.
💎Agar aapka @keyframes 0% se 100% hai, to ye usi order me chalega.
2) reverse
💎Animation ka order ulta ho jata hai: end se start.
💎Agar @keyframes 0% → 100% likha hai, to ye 100% se 0% chalega.
👉🏻Example
.box {
  animation: move 2s linear infinite;
  animation-direction: reverse;
}
@keyframes move {
  0%   { transform: translateX(0); }
  100% { transform: translateX(100px); }
}

.box {
  animation: move 2s linear infinite;
  animation-direction: normal; /* same as default */
}

3) alternate
💎Pehli baar normal, dusri baar reverse, phir normal, phir reverse… aise chalta rahega.
💎Back-and-forth effect banata hai (smooth wapas aane wala).
👉🏻Example
.box {
  animation: move 2s linear infinite;
  animation-direction: alternate;
}
Result: Box left → right → left → right (smoothly).

4) alternate-reverse
Pehli baar reverse, dusri baar normal, fir reverse, fir normal…
.box {
  animation: move 2s linear infinite;
  animation-direction: alternate-reverse;
}
Result: Box right → left → right → left.

/***************************************************/
👉🏻animation-fill-mode ka kaam
Normally jab CSS animation run hota hai:
🟢Start hone se pehle element apni normal style me hota hai.
🟢Animation khatam hone ke baad element wapis normal style me chala jata hai.
Lekin kabhi kabhi hum chahte hain ki:

💎Animation start hone se pehle hi first frame ka style lag jaye.
💎Ya phir animation khatam hone ke baad last frame ka style laga rahe.
💎Ya dono ho.
Isi control ke liye hum use karte hain animation-fill-mode.

1. none (default)
💎Animation se pehle → normal style
💎Animation ke baad → normal style (wapis jaata hai)
👉🏻Example:
div {
  animation: move 2s;
  animation-fill-mode: none;
}
Behavior:
🚶 Start: normal
🏁 End: wapis normal

2. forwards
💎Animation ke baad → last keyframe ka style laga rehta hai
💎Start hone se pehle → normal style
div {
  animation: move 2s forwards;
}
Behavior:
🚶 Start: normal
🏁 End: freeze on last frame

3. backwards
💎Animation start hone se pehle (delay me bhi) → first keyframe ka style lagta hai
💎Khatam hone ke baad → wapis normal style
div {
  animation: move 2s backwards;
  animation-delay: 2s;
}
Behavior:
🕒 Delay me bhi → first frame ka style
🏁 End: wapis normal

4. both
💎Delay me → first keyframe ka style
💎End me → last keyframe ka style laga rehta hai
div {
  animation: move 2s both;
  animation-delay: 2s;
}
Behavior:
🕒 Delay me → first frame ka style
🏁 End: freeze on last frame
Yaad Rakhne ka Shortcut

forwards → "End me freeze ho jao"
backwards → "Start me hi style lagao"
both → "Start me lagao + End me freeze karo"
none → "Kuch extra mat karo"
