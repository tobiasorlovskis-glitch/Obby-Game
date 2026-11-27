# How to Merge a Step and Build the Finish in an Obby

This guide covers how to connect/merge the final obstacle step to the finish platform, anchor parts properly, and set up a celebration win pad.

---

## 1. How to Merge a Step to the Finish Platform in Roblox Studio

Depending on how you want them connected, choose one of these methods:

### Method A: Group into a Model (Best & Most Flexible)
1. In the 3D viewport or Explorer window, hold **Ctrl** and click both your **final step part** and the **Finish platform**.
2. Press **`Ctrl + G`** (or right-click -> **Group as Model**).
3. In the Explorer, rename the new Model to `FinishArea`.
4. Select the model and make sure **Anchored** is turned **ON** (`Alt + A`) so parts don't fall into the void when playtesting!

### Method B: Solid Modeling (Union)
If you want the step and finish pad to become a single physical block:
1. Select the step part and the finish platform together.
2. Go to the **Model** tab in the top ribbon.
3. Click **Union** (shortcut: **`Ctrl + Shift + U`**).
4. *Tip:* Both parts will now share the same material and color.

### Method C: Snapping & Aligning
To get the step touching the finish pad perfectly:
1. In the **Model** tab, check the **Snap to Grid** setting (set **Rotate** to `45°` and **Move** to `1 stud` or `0.5 studs`).
2. Use the **Move Tool (`Ctrl + 2`)** to drag the step until it aligns flush with the finish platform edge.

---

## 2. Setting Up the Finish / Win Pad

1. **Make the Finish Pad Stand Out**:
   - Change the Part Color to bright yellow/gold or green.
   - Set Material to **Neon** or **Foil**.
2. **Add a Spawn / Winner Area**:
   - Add a victory platform with winners' gear, speed coils, or a slide back down!
3. **Add the Victory Script**:
   - Right-click your Finish Pad in Explorer -> **Insert Object** -> **Script**.
   - Copy the code from [FinishPadScript.lua](file:///c:/Users\tobso\Desktop\AI%20INVENTORS\Lesson%206waq\FinishPadScript.lua) into this script.

---

## 3. Important Checklist
- [ ] Are all parts **Anchored**? (`Alt + A`)
- [ ] Is **CanCollide** set to `true` on the step and finish platform?
- [ ] Did you test jump from the last step to the finish pad to make sure it's possible to reach?
