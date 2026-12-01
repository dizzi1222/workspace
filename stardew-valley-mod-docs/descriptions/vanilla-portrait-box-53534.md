---
modId: 53534
name: "dizzi Vanilla Portrait Box"
platform: "nexus"
version: "1.3.0"
status: "needs-credit"
gameVersion: "1.6.15"
---

# 📦 dizzi Vanilla Portrait Box
**Fixes oversized dialogue portraits when using Dialogue Display Framework Continued (DDFC).**

> ⚡ **Drop-in install.** Copy the folder into your `Mods` folder. No scripts, no configuration.
> Looking for the portrait style selector? That's a different mod: [dizzi Portrait Style Switcher](https://www.nexusmods.com/stardewvalley/mods/53533).

---

## 🐛 The problem

Several portraits ship as **4x sheets (256px cells)**. DDFC crops portraits with a default **64x64** width and height, so for those NPCs it displayed an enlarged fragment of the sheet instead of the face. Sophia and Olivia had the opposite problem in Spirit's Eve: their vanilla-size sheets (128x640, 64px cells) got a 4x crop.

## 🔧 What this pack does

- **Disables DDFC** (its own official `disabled` flag) for **Alecto, Leilani, Jas, Aideen, Tempysta and OldMariner**, so they use the vanilla dialogue box.
- **Sophia and Olivia (Spirit's Eve):** uses a 64x64 portrait crop for that appearance key only. Their normal portrait the rest of the year is untouched.
- **Jas:** loads a 128x256 portrait (64x64 cells) so it matches what DDFC expects.

Every other NPC (Pretty Anime, OO's, Genderbends, SVE with 64px cells) keeps using DDFC normally.

> 🧩 Both DDFC dictionary keys (`Mangupix` and the legacy `aedenthorn` one) are patched, at priority `Late + 100`.

---

## 📦 What is in this download

- `manifest.json`
- `content.json`
- `README.md`
- `assets/Jas.png`: the Jas portrait mentioned above. *Credit: [author / source of Jas.png].*

All other portraits you see come from the original authors' mods, already installed on your machine.

---

## 🚀 Installation

1. Download the file with **Manual** (Vortex works too, but isn't needed).
2. Unzip it.
3. Copy the mod folder into your `Stardew Valley/Mods` folder.
4. Launch the game through SMAPI.

> 💡 **Vortex asking for mod rules?** None are needed for this mod.
> 🔍 **Portraits look broken?** Check the SMAPI log (smapi.io/log). The cause is usually a portrait mod that's missing or incomplete. To check whether it's this pack, test the NPC with the pack removed.

---

## 📋 Requirements

- Content Patcher 2.3.0 or newer
- SMAPI 4.0.0 or newer

**Optional:** Dialogue Display Framework Continued 0.7.5+ (without it the DDFC changes do nothing), and `kent girl` (only for the KentGirl style of the Style Switcher).

---

## 🙏 Credits

Every portrait belongs to its original author. This pack contains compatibility flags and the Jas portrait credited above.

---

## ⚠️ Pendientes (v1.3.0)
- [ ] Indicar de qué mod sale `Jas.png` y completar el crédito, o hacer que el script lo genere localmente
- [ ] Corregir `UpdateKeys` (53416 → 53534)
- [ ] Corregir el README (7 vs 8 NPCs) y los typos ("retratoAmpliado", "replaces")
- [ ] Actualizar la descripción en la página (hoy dice "no assets", "5 NPCs", "2 archivos")