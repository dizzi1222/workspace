---
modId: 53533
name: "dizzi Portrait Style Switcher"
platform: "nexus"
version: "1.0.0"
status: "ready"
gameVersion: "1.6.15"
---

# 🎭 dizzi Portrait Style Switcher
**A per-NPC portrait style selector for Content Patcher.**

> 💡 **Recommended: install with an AI assistant or agent.**
> Give this page and the included install script to ChatGPT, Claude, Gemini, or an agent with terminal access (Claude Code, Gemini CLI). Tell it where your Mods folder is and which styles you want, and let it guide you through both parts: **installing the source mods** and **placing the portrait assets** with the script. It can also diagnose anything that comes out missing.

---

## ✨ What it does, and why it exists

If you install several portrait mods, only one of them wins each NPC, and the winner is decided by load order, not by you. Changing it means editing files by hand.

This pack adds a **per-NPC, per-style toggle** on top of the portraits you already have installed. Every style is loaded from the mod that provides it. The switcher only decides which installed mod wins for each NPC, using Content Patcher's own Priority and Conditions.

**🎨 11 styles plus Vanilla:** Pretty, Beautiful, OO's, Dacar, Lannah, Rasmodia, FadeHeim, Buxom, Skimpy Bachelor, Felicia and Kent Girl.

**🗺️ Coverage:** the vanilla cast, Stardew Valley Expanded, East Scarp, and the random social NPCs (Dwarf, Gil, Gunther).

**Why the portrait authors don't ship this themselves:** a usable switcher has to reference the internal asset paths of every competing portrait mod, and the list has to be kept current as each of them updates. No single portrait author can reasonably maintain that.

---

## 📦 What is in this download

- ⚙️ Content Patcher config files for the switcher and the force-load packs (`content.json`, `config.json`, `manifest.json`)
- 📄 Documentation (`NPCS.md`, `PLAN.md`)
- 🛠️ Two install scripts, shipped as `.txt` files and run with bash (see Installation)

**It does not include the portrait artwork of the style authors.** The install script copies it from the source mods you already have installed. The portraits belong to their respective authors and are not modified, recoloured or redistributed here.

If a style's source mod isn't installed, that style simply isn't selectable. Nothing else is affected.

> ⚠️ Esta frase solo es cierta si se saca `PortraitMermaid.png` del zip.

---

## 🚀 Installation

### 🤖 Option A: AI-assisted (recommended)
1. Install the source mods for the styles you want (list below).
2. Unzip the archive into your Mods folder.
3. Hand the install script (`install.bat.txt`) to your AI assistant or agent, tell it your Mods path, and let it walk you through the asset copy or run it for you.
4. Restart Stardew Valley through SMAPI.

### 🔧 Option B: Manual
1. **Install the source mods** for the styles you want. Only the ones you actually use are needed.
2. **Unzip the archive into your Mods folder.**
3. **Run the install script.** Open Git Bash (or WSL) inside the switcher folder and run:
   `bash install.bat.txt`
   It copies the PNGs from your installed source mods into this pack's `assets/` folders. It doesn't use symlinks and doesn't modify `content.json` or `config.json`.
4. **Read the output.** The `TOTAL` line should show all assets copied, and `no source` should be 0. If it isn't, one of your source mods is missing or outdated.
5. **Restart Stardew Valley** through SMAPI. Styles are chosen per NPC in the mod's config menu.

🆘 If the script errors out, paste the terminal output (not the whole script) into the comments or into any AI assistant and ask what's missing.

---

## 📋 Requirements

- Content Patcher 2.3.0 or newer
- SMAPI 4.0.0 or newer
- Dialogue Display Framework Continued (DDFC) 0.7.5 or newer
- DDFC Scaler 2.0.0 or newer

### 🎁 Optional source mods (only for the styles you want)
- Pretty Anime Portraits / Pretty Anime Genderbends (SerDakota)
- Bountiful Beauties Vol. 1 and 2 (TheMud)
- OO's Anime Style Skimpy Portraits, and its SVE edition (TwoCircles)
- Dacar's portrait packs (DacarTheGorilla)
- Lannah - Female Lance (Nom0ri)
- FadeHeim's Rasmodia and East Scarp anime style portrait (FadeHeim)
- kent girl (ZEROp1xe1)
- Stardew Valley Expanded (FlashShifter)
- East Scarp (LemurKat), needed for Aideen

🔞 *Optional adult content. Safe to skip if you don't want it.*

---

## 🙏 Credits

Every portrait style belongs to the author listed above. Please endorse their mods. The switcher logic and force-load packs are mine.