<p align="center"><a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/portada.en.jpg" alt="Last Hospital Split. One story, told to both of you." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL/archive/refs/heads/main.zip"><img src=".github/img/b-zip.en.svg" alt="Download ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405"><img src=".github/img/b-orig.en.svg" alt="Original mod"></a>
  <a href="#mods"><img src=".github/img/b-todos.en.svg" alt="All LX mods"></a>
</p>

<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `v0.2.0` · `CC0` · [What's new](CHANGELOG.md)

</div>

# LX Last Hospital Split-Screen + Gamepad

Split-screen (splitscreen, local couch co-op) and gamepad patch for [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405), on Project Zomboid Build 42: two players, one PC, a controller each.

Last Hospital tells its story to one player. In split-screen it kept mixing up who the hero was, and player 2 was left out of the scenes.

<table>
  <tr>
    <td width="33%" valign="top">Both watch the scenes and play the small games.</td>
    <td width="33%" valign="top">Tasks, tips and the countdown on each half.</td>
    <td width="33%" valign="top">Player 1 leads the story and player 2 makes it to the end with them.</td>
  </tr>
</table>

> [!NOTE]
> **Early version.** Tested outside the game so far: cameras, animations, textures and real frame rates still need a real game. If something breaks, tell me in which scene.

<h3><img src=".github/img/t-hace.en.svg" alt="What it does" width="100%"></h3>

- **Scenes for both.** The scene fills the screen and the world is drawn only once, both players are protected while it lasts, and both controllers work in dialogues and small games.
- **Player 1 leads, player 2 helps.** Player 2 presses X on a goal to call player 1, or holds X to go back to player 1.
- **Player 2 stays in the story.** Never left behind when the story moves, and comes round next to player 1 instead of dying before the ending.
- **Everything on your own half.** Tasks, tips, the countdown and the sights.
- **Danger counts both.** Soldiers and snipers go for the more exposed player.
- **Light mode, made for modest PCs.** Steady lights, lighter pictures and vehicles, and fewer zombies. On by default, and you can turn it off.
- **LX Split Aim and LX Co-op Fixes keep working.** The original puts other mods to sleep during the story. These stay awake.
- **Nothing of Last Hospital is redistributed.** Its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped and you are told on screen when the game starts.

### Light mode

The original asks for a lot: searchlights that never stop moving, armoured vehicles of 86,000 triangles, about 6 GB of uncompressed pictures and more than 300 zombies in one building. Light mode is on by default. Change it in **Options → MODS → LX Last Hospital**.

| What | With light mode |
|---|---|
| Lights | Steady: no sweeping searchlights, flickering lamps or moving torches. |
| Night | Brighter and even, indoors and outdoors. |
| Way to the goal | Dots on the screen instead of a lit floor. |
| Scene pictures | Up to 800 pixels a side; animations, up to 500. |
| Army vehicles | About a twentieth of the triangles. |
| Scenes that fill the screen | The world behind them is not drawn. |
| Water and fire | Water rises in steps and fewer flames are drawn. |

Separately, **Fewer zombies and soldiers** leaves a third of the zombies on each floor and half of the soldiers. It also makes the night easier.

The story and the goals are the same.

### With other mods

The original puts other mods’ tasks to sleep while it tells the story. The LX mods that fix split-screen, controllers or performance stay awake: LX_SplitAim, LX_CoopFixes, LX_BetterPerformanceOnLowPCs, LX_LogFixes, LX_GunworksSplit, LX_RasBodySplit, LX_HeliPackSplit, LX_SPLITSCREEN_*. The ones that bring people or needs (Amy, Bandits, taxi, Lifestyle) rest, as the author intended. During scenes the aim assist of LX_SplitAim switches off, because the right stick is the hand, and then goes back to how it was.

<h3><img src=".github/img/t-mando.en.svg" alt="The two of you" width="100%"></h3>

Player 1 is the lead and player 2 comes along.

| When | What happens |
|---|---|
| Player 2 joins | They appear next to player 1. They can join when the first scene in the hall ends. |
| In a scene | It fills the screen; with the option off, both halves show the same. Both players are protected, and both controllers work in dialogues and small games. |
| When it ends | Each goes back to where they were. If the scene took player 1 somewhere else, player 2 appears next to them. |
| <kbd>X</kbd> on a goal (player 2) | Calls player 1, if they are within 14 tiles and on the same floor. |
| <kbd>X</kbd> held (player 2) | Goes back to player 1, if they are far away or on another floor. |
| Player 2 is about to die | They come round next to player 1. Player 1 keeps the original scene. |
| What you need to get out | Whatever either of you carries counts, except the uniform: player 1 has to wear it. |
| Soldiers and snipers | They go for the more exposed player. |
| Before the free night | Neither of you goes out to the street. |

With one player the story is the original one.

### Keyboard, mouse and controllers

Player 1 can use keyboard and mouse or a controller; everyone else needs a controller. In a scene all of them work at once, and the prompts show the controls of whichever was used last. Outside scenes each player reads their own.

Player 2 can call player 1 with <kbd>X</kbd> only when player 1 is free: if they are aiming, attacking or in the middle of an action, the prompt says so.

<h3><img src=".github/img/t-instalar.en.svg" alt="Installing" width="100%"></h3>

**Needs:** [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853), [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405).

1. **Get the ZIP.** It is not on Steam yet: [download it here](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL/archive/refs/heads/main.zip), unzip it and copy the folder to your mods, as explained below. On Steam, subscribe to [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853) and [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405).
2. **Put LX below.** Under **Mods** in the main menu, enable them all and keep this one after ZombieBuddy and Last Hospital. `mod.info` already declares it. Enabling it once covers every player. Saves keep their own list: change it there too.
3. **Say yes to ZombieBuddy.** The first time, it asks whether it can load the Java part of this mod. That is normal: until you approve it, nothing is loaded.
4. **Start a new game** in Last Hospital and add player 2 when the first scene in the hall ends.

<details>
<summary><b>Installing by hand</b></summary>

1. Download [the ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL/archive/refs/heads/main.zip) and unzip it.
2. Rename the folder `LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL-main` to `LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL` and copy it into your mods folder:
   - Windows: `C:\Users\<you>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. The result must be `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL\42\mod.info`. Start the game, open **Mods** and enable it.

</details>

### Known limits

- Hiding, taking cover on the bridge and climbing the ladder are for player 1 only.
- The original only comes in English and Russian.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.en.svg" alt="More mods for two" width="100%"></h3>

**Mods ask for “the player”. Player 1 always answers.** Split-screen is the mode that carries the most bugs in stable B42, and the mods worth playing with are built for singleplayer or online. On a gamepad it is worse: the new aiming will not even let you shoot a zombie on the ground. The LX mods close that gap. Each one stands alone: install only what you need.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Hit the one crawling at your feet again." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Bandits finally know there are two of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Two go in. Two come out." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Call a cab in the middle of the apocalypse." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. We kill your loved ones. How may I help you?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. NPCs see both of you. And act on it." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. The one to install first." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. Player 2 gets to fly too." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. One drives. The other shoots from the roof." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. A squad for each of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Build without opening the giant window." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Shotgun, machete and backpack from minute one." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Start fighting, not grinding." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cooks for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Two families. One screen." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. One button to get your friend back up." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Leg wound? Get on my shoulder." width="15%"></a>
<img src=".github/img/m-last-hospital-aca.jpg" alt="Last Hospital Split. One story, told to both of you." width="15%">
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. She stays with both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. One partner each. Nobody shares." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Your son finally sees both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. The map keeps filling up as you travel." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Go down together. One mask each." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. A car shows up and the screen doesn’t freeze." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. The grenade lands where you aim." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Dance together. The world already ended." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. Player 2 comes back just as you left them." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. They come by car. And now for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Don’t let the body pile slow you down." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. The game paints everything twice. This mod spreads it out." width="15%"></a>
</p>

<details>
<summary><b>What each one does</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Hit the one crawling at your feet again.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Bandits finally know there are two of you.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Two go in. Two come out.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Call a cab in the middle of the apocalypse.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). We kill your loved ones. How may I help you?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). NPCs see both of you. And act on it.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). The one to install first.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). Player 2 gets to fly too.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). One drives. The other shoots from the roof.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). A squad for each of you.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Build without opening the giant window.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Shotgun, machete and backpack from minute one.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Start fighting, not grinding.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cooks for both of you.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Two families. One screen.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). One button to get your friend back up.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Leg wound? Get on my shoulder.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). She stays with both of you.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). One partner each. Nobody shares.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Your son finally sees both of you.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). The map keeps filling up as you travel.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Go down together. One mask each.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). A car shows up and the screen doesn’t freeze.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). The grenade lands where you aim.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Dance together. The world already ended.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). Player 2 comes back just as you left them.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). They come by car. And now for both of you.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Don’t let the body pile slow you down.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). The game paints everything twice. This mod spreads it out.

</details>

Found a bug? [Tell me here](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL/issues) and attach the end of your `console.txt` file.

If these mods made your co-op run work, you can buy me a coffee.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.en.svg" alt="Buy me a coffee"></a>

### License

**CC0 1.0 Universal**, public domain. Do whatever you want with it: copy it, change it, put it in a modpack, publish it, sell it. No permission needed, no credit required (though it is always welcome). See [`LICENSE`](LICENSE).

How it is built, for anyone reading the code: [in Spanish](README.es.md).

<p align="center"><sub>Mods made by <a href="https://github.com/litoxperaloca">litoxperaloca</a>, not affiliated with The Indie Stone. Project Zomboid is theirs, and each original mod belongs to its author.</sub></p>
