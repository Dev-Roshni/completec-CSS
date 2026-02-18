💥💥Container-queries
1. Simple Soch
🤔Tum media queries jaanti ho na?
Media query ka matlab hota hai:
"Screen ka size dekho, aur uske hisaab se design
 badlo."
🙋‍♂️Container query ka matlab hota hai:
"Screen ka size mat dekho — jis box (container)
 ke andar element hai, us box ka size dekho, aur uske hisaab se design badlo."

2). Real-Life Example
Socho tumhare paas ek card hai.
💥Kabhi card chhote box me hota hai (sidebar me)
💥Kabhi bade box me hota hai (main content area me)
Media queries se tum sirf screen ka size dekh sakti ho —
Lekin agar screen bada hai lekin tumhara card ek chhote 
sidebar me hai, to media query fail ho jayegi.
👉🏻Container query bolegi:
“Mujhe screen ka size nahi dekhna, mujhe sirf
 apne parent box ka size dekhna hai.”

3). Kaam ka Rule
Container queries chalane ke liye do kaam karne padte hain:
✨💫Step 1: Parent container ko query-able banao
.parent {
  container-type: inline-size;
   /* width track karne ke liye */
}
📌 Ye line bolti hai: "Ye box apne size ke hisaab se style change kar sakta hai."

💥💎Step 2: Container ke size ke hisaab se styles likho
@container (min-width: 500px) {
  .card {
    flex-direction: row; /* agar box bada ho gaya to row me arrange karo */
  }
}
📌 Ye bolta hai: "Agar parent ka width 500px se zyada ho, to card row me aa jaye."

4) Pura 👉🏻Example
<div class="parent">
  <div class="card">
    <img src="image.jpg">
    <p>Hello world</p>
  </div>
</div>

.parent {
  container-type: inline-size; /* Step 1 */
  border: 2px solid gray;
}

.card {
  display: flex;
  flex-direction: column; /* default for small box */
}

@container (min-width: 500px) { /* Step 2 */
  .card {
    flex-direction: row; /* large box me row layout */
  }
}
💎💎💎5. Simple Samjh

🟢Media Query = Screen ka size dekho
🟢Container Query = Box ka size dekho
🟢Use = Jab ek hi component alag-alag size ke boxes me use ho raha ho


