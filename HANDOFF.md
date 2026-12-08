# NR-CORE local setup — handoff

State as of 2026-12-06. Everything lives in `C:\Users\trade\Documents\GitHub\NR-CORE`.
The older working copy at `C:\Users\trade\Desktop\pservertest` is no longer used and can be deleted.

## What this is

- **Server:** [cp-nilly/NR-CORE](https://github.com/cp-nilly/NR-CORE), a Realm of the Mad God private server.
  It is C# on .NET Framework 4.6 and has two processes:
  - `bin\server.exe`: the account/HTTP server on `127.0.0.1:8080`.
  - `bin\wServer.exe`: the game server on port `2050`.
- **Database:** Redis, installed as a Windows service on port 6379, which starts with Windows.
- **Client:** NR-27.7.X13 (ActionScript), in `NR-27.7.X13\`. It runs two ways:
  - **Desktop:** in the AIR runtime (`adl64.exe`) from the AIR SDK in `SDK\AIRSDK_51.5.1`.
  - **Browser:** in [Ruffle](https://ruffle.rs) (a Flash player written in Rust/WebAssembly), served by `web\server.mjs` on `http://127.0.0.1:8000`. See "Browser client" below.
- **Imported enemy behaviors:** the enemy behavior library from [Zolmex/alloy-server](https://github.com/Zolmex/alloy-server) is imported and adapted. Details are in the "Alloy behavior import" section below.

## Daily use

1. Run `StartServers.bat`. It opens one window each for the account server, the game server and the browser front end; wait about 10 s for wServer to finish loading.
2. Play either way:
   - in a browser at http://127.0.0.1:8000/
   - or on the desktop with `NR-27.7.X13\Play.bat`
3. To stop everything, close the windows, or run `Stop-Process -Name server, wServer, node`. That also stops any other Node.js programs you have running.

Don't start the servers twice, because the second pair fails on the ports already in use.

Account `account.1` in Redis has `admin 1` and `rank 100`.

## Building

**Everything at once:** run `RebuildAll.bat`. It builds the servers, the browser client and the desktop client, in that order, and stops at the first failure.

- **Running servers:** if `server.exe` or `wServer.exe` from this repo's `bin\` is running, the script closes it first, because the running servers lock their DLLs. It starts them again in their own windows afterwards, even when the build fails. Servers that were not running stay closed.
- **Options**, in any order:
  - `RebuildAll.bat start` starts both servers afterwards either way.
  - `nopause` skips the closing pause, for use from other scripts.
- **Browser front end:** whenever the script starts any server, it also starts the browser front end (`node web\server.mjs`, in an "NR web" window) if nothing answers on its port (`WEB_PORT`, default 8000). A front end that is already running is left alone; reload the page to get the new client.
- **Left running:** a running desktop client. Restart `Play.bat` to get the new client.

### Server

Run `Build.bat`. It does two things:

1. `tools\nuget.exe restore server.sln`.
2. `dotnet msbuild server.sln -p:Configuration=Debug -p:FrameworkPathOverride=<repo>\tools\refasm-net46\build\.NETFramework\v4.6`.

Notes:

- No .NET 4.6 targeting pack is installed. `FrameworkPathOverride` points the build at reference assemblies from the `Microsoft.NETFramework.ReferenceAssemblies.net46` NuGet package, which is unpacked in `tools\`.
- `dotnet restore` can't restore the `packages.config` projects, so the build uses `nuget.exe` for that.
- These messages during the build are harmless:
  - the restore line "PackageReference Version unrecognized"
  - MSB3245 about `System.Threading.Tasks.Dataflow`
  - the NuGet vulnerability warnings
- Output goes to `bin\`. The game data is not in `bin\`: see "Game data" below.

### Client

Java and Node.js need to be on PATH. In `NR-27.7.X13\`:

- `BuildDesktop.bat` builds `bin-debug\WebMain-debug.swf`, the debug SWF that `Play.bat` runs.
- `BuildWeb.bat` builds `bin-web\WebMain.swf`, the release SWF for the browser.

Sprites and XMLs are not compiled into the SWF. The client downloads them from the server at startup (see "Game data" below), so changing them needs no client build.

Notes:

- The scripts call the mxmlc jar directly. `mxmlc.bat` breaks arguments that contain `=`.
- Leave out `-load-config` so the default `air-config` is used. With `flex-config` the build fails with "Missing builtin type float".
- `src\flashx\textLayout\formats\VerticalAlign.as` is a small constants shim that I added, because the AIR SDK doesn't ship that class.
- The SWFs that AIR SDK 51 produces do not run in standalone Flash Players (11.9 and 32 both show a blank screen). That is why the client runs through `adl64.exe`, using the descriptor `bin-debug\NRClient-app.xml` (content `WebMain-debug.swf`, 800×600, renderMode direct).

### Browser client (Ruffle)

The same client runs in any modern browser through Ruffle 0.8 (from npm, `@ruffle-rs/ruffle`). Ruffle picks its renderer itself; on this PC it chose `wgpu-webgl`.

**Pieces:**

| File | What it does |
|---|---|
| `web\server.mjs` | Node server on `127.0.0.1:8000`: serves the page, Ruffle and the SWF, and proxies everything else to the account server on 8080, so the browser only ever talks to one origin and needs no CORS. `/ws` is a WebSocket↔TCP bridge to wServer on 2050. Settings come from env vars `WEB_HOST`, `WEB_PORT`, `ACCOUNT`, `GAME`, `SWF` (see the top of the file). |
| `web\public\index.html` | The Ruffle page. It passes the flashvar `env=web` and maps sockets to `127.0.0.1:2050` (the address in `wServer.json`) onto `/ws`. Optional URL options: `?renderer=webgpu\|wgpu-webgl\|webgl\|canvas`, `&quality=low\|medium\|high\|best`. |
| `web\package.json` | Dependencies: `@ruffle-rs/ruffle` and `ws`. Run `npm install` in `web\` after a fresh clone. |
| `NR-27.7.X13\BuildWeb.bat` | Builds the release SWF for the browser into `NR-27.7.X13\bin-web\WebMain.swf`. |

**Client changes made for the browser** (all in `NR-27.7.X13\src`):

- A `web` environment: `BuildEnvironment.WEB`, `BuildEnvironments.WEB = "web"`, a case in `ApplicationConfig`, and the new `kabam\rotmg\application\impl\WebSetup.as`. It sends account requests to whatever origin served the SWF.
- `appengine\impl\AppEngineRetryLoader.as` now inflates a copy of each reply. Ruffle empties a `ByteArray` whose `inflate()` fails, and that broke uncompressed replies.
- `util\redrawers\GlowRedrawer.as` restores sprite transparency with `copyChannel` instead of `draw(..., BlendMode.ALPHA)`, which Ruffle doesn't support (sprites had black boxes). The desktop AIR client gives the same result either way.
- `TextureRedrawer.clearCache()` and `CachingColorTransformer.clear()` drop their caches without calling `dispose()`. They run on every map change, and map squares and objects can still be drawing those bitmaps. Ruffle shrinks a disposed bitmap to 0×0, and its GPU renderer then crashes the whole player ("wgpu error … Dimension X is zero").
- `sound\SoundEffectLibrary.as`: `updateVolume` and `updateTransform` loop over the dictionary keys (the sound channels) with `for…in`. They used `for each`, which yields the volumes, so moving the sound-effects slider threw a type error. That bug existed under AIR too.

**Server fix found while testing:** `wServer\networking\handlers\PlayerShootHandler.cs` now ignores a shot that arrives while the player is between worlds. It used to throw a `NullReferenceException` and disconnect the client.

**Build notes:**

- `-compiler.float=false` is required. AIR SDK 51 otherwise writes ABC bytecode 47.16, which Ruffle rejects ("VerifyError #1107: The ABC data is corrupt"). With it off, the bytecode is the Flash Player 46.16 format.
- mxmlc only finds `air-config.xml` through the `-Dflexlib=<sdk>\frameworks` Java property, so `BuildWeb.bat` passes that.
- The proxy strips `Content-Encoding: deflate` from account-server replies. `server.exe` sends raw deflate, and the client inflates replies itself, as it does under AIR.

**Known limits in the browser:**

- News images hosted on Discord are blocked by the browser (CORS), so those tiles show the default art. The errors in the console are harmless.
- Hardware acceleration (the client's Stage3D path, off by default) has not been tested under Ruffle. Leave it off if anything looks wrong.
- Checked so far: title screen, guest play, character creation, entering the Nexus, movement and server sync. Combat, dungeons and sound have not been played through in the browser yet.
- To let other machines connect, start the web server with `WEB_HOST=0.0.0.0` and open port 8000 in the firewall. `server.exe` and `wServer` can stay on localhost, because the web server bridges to them.

## Game data (one set, on the server)

All game data lives in `resources\` at the repo root, which is tracked in git. It originally came from the community `resources.rar` and used to sit in the ignored `bin\resources\`. Both servers find it through `"resourceFolder": "../resources"` in `server\server.json` and `wServer\wServer.json`; the build copies those files into `bin\`.

| Folder | What it holds |
|---|---|
| `xmls\client\` | The 79 game XMLs (objects, items, tiles, dungeons, skins…). The servers use them as game data, and the client downloads the same files. |
| `client\sprites\` | 136 sprite sheets and UI images, previously embedded in the client. |
| `client\models\` | 47 3D models (`.obj` text) for 3D objects. |
| `client\data\` | Particle effects, pro tips and the title-screen map background. |
| `textures\`, `worlds\`, `data\`, `web\` | Unchanged from upstream: remote textures, maps, server settings, and files the account server serves (music, sfx, crossdomain.xml). |

**To change a sprite or an XML,** edit the file in `resources\` and restart `server.exe` and `wServer.exe`. No client rebuild is needed, and players get the new file the next time they start the game.

How it works:

- At startup `server.exe` reads `xmls\client\` and `client\` into memory (`Resources.clientAssets` in `common\resources\Resources.cs`). It serves each file at `/assets/<path>` and a generated `/assets/manifest.json` that lists every file with a content hash (`server\RequestHandler.cs`).
- The client requests `/assets/<path>?v=<hash>`. The server marks those responses cacheable forever, so a browser re-downloads a file only after its content changes. The manifest is always revalidated.
- `WebMain` downloads everything, 8 at a time, behind a "Loading assets… N%" text, before it starts the game (`kabam\rotmg\assets\RemoteAssets.as`). The former `[Embed]` classes keep their names and read their data from `RemoteAssets`, so the rest of the client code is unchanged.
- Code that runs before the download finishes must wait for it. `ClassesConfig` parses the players XML through `RemoteAssets.whenLoaded`. `EmbeddedData`'s file lists and `EmbeddedAssets.models_` are built on first use, because the context touches those classes before the download finishes.
- Still embedded in the SWF: fonts, the vector `.swf` art, and the texture shader.
- XML **additions** still work as before: `*.xml` files anywhere under `resources\xmls\` reach the client through `/app/getServerXmls`. A brand-new file in `xmls\client\` is not picked up by the client, because `EmbeddedData.as` lists those files by name.

When the switch was made, the server's copies of `EmbeddedData_EquipCXML.dat` and `EmbeddedData_ObjectsCXML.dat` were newer than the client's (September vs August 2017: fame items, Backpack activation, 0x0754 Marketplace instead of Pet Upgrader). The server's versions are the ones that remain.

**Load time:** startup is slower than with everything embedded. On a local server with a warm cache, the character list was ready at about 2.5 s with the old SWF and 4.0–4.3 s now. The 265 downloads take about 0.75 s even from cache, and parsing the assets afterwards runs about 30 % slower. A first-time visitor downloads about 4.3 MB instead of the 3.8 MB SWF. In return the client compiles in about 5 s instead of 17 s. `web\server.mjs` also gzips Ruffle itself, cutting its first-visit download from about 15 MB to 5 MB.

## Repo layout and git

| Path | Tracked? | Notes |
|---|---|---|
| `common\`, `server\`, `wServer\`, … | yes | upstream NR-CORE source |
| `wServer\logic\alloy\` | yes | alloy behavior import (commit `5f53dea`) |
| `Build.bat`, `StartServers.bat`, `HANDOFF.md` | yes | |
| `web\` (except `node_modules\`) | yes | browser front end |
| `web\node_modules\` | ignored | restore with `npm install` in `web\` |
| `web-client\` | ignored, unused | leftover partial PixiJS project from 2026-12-04; safe to delete |
| `resources\` | yes | all game data (see "Game data"); moved here from the ignored `bin\resources\` on 2026-12-06 |
| `bin\` | ignored | build output; `bin\server.json` and `bin\wServer.json` are copied from `server\` and `wServer\` by the build |
| `packages\` | ignored | NuGet restore |
| `SDK\` | ignored | AIR SDK, installed by the AIR SDK Manager |
| `tools\` | ignored | `nuget.exe`, reference assemblies, `logs\` |
| `NR-27.7.X13\` | yes (source) | client; its own `.gitignore` leaves out `bin-debug\` (except `NRClient-app.xml`) and `bin-web\`. The root `.gitignore` re-includes `src\kabam\rotmg\build\` and `src\kabam\rotmg\packages\`, which its generic `build/` and `packages` rules had kept out of git (36 files; a fresh clone could not compile the client before). |

Upstream also ignores `wServer/logic/db/*.cs`, so a new behavior file placed in that folder won't be committed.

## Alloy behavior import

**Files:** all of the alloy code is in `wServer\logic\alloy\`.

| File | What it does |
|---|---|
| `Library\BehaviorLib.*.cs` (18 files) | Alloy's behavior definitions, nearly verbatim. Only the `using` lines and the namespace were changed. |
| `AlloyCore.cs` | Base classes (`BehaviorScript`, `WrappedScript`, `BehaviorTransition`), enums, and the `Alloy` helper class. Also holds a `System.ValueTuple` shim, because tuple syntax doesn't exist on net46. |
| `Actions.cs` | Alloy-named actions. Some are written fresh (Shoot, Follow, StayAwayFrom, Wander, MoveTo, Spawn, Timed, Sequence, map edits, loot). Others wrap the existing NR behaviors. |
| `Transitions.cs` | Alloy-named transitions. |
| `ProjectilePaths.cs` | Alloy's projectile-path types, kept so the library compiles. The paths themselves are not simulated. |
| `BehaviorDb.Alloy.cs` | At startup, reflects over `BehaviorLib` and registers each `[CharacterBehavior]` state. |
| `LICENSE-alloy-server.txt` | Alloy's MIT license. Keep it. |

**Hooks into NR code:**

- `wServer.csproj`: adds `<LangVersion>latest</LangVersion>` and `<Compile Include="logic\alloy\**\*.cs" />`.
- `logic\BehaviorDb.cs`: calls `LoadAlloyBehaviors()` before `InitDb = null`.
- `realm\Entity.cs`: `OnChatTextReceived` forwards chat to `PlayerTextTransition`.

**Load rules:**

- An enemy whose id isn't in the game XML is skipped.
- An enemy that already has an NR behavior is never replaced.
- A behavior that throws is logged and skipped.

Expected startup line:
`[alloy] Behavior library: 273 loaded, 56 skipped (object not in game XML), 0 skipped (already defined), 0 failed.`

**Compromises and known limits:**

- **Speeds:** alloy speeds are in tiles/s. They are converted to NR units with `(t - 0.74) / 5.55`, in `Alloy.ToNrSpeed`.
- **Projectiles:** the X13 client can't receive custom projectiles, so alloy's custom bullets (with their own damage, lifetime and path) are mapped by name to the enemy's XML projectile, falling back to projectile 0. Damage and flight follow the XML.
  - Archdemon Malphas and Dr Terrible log warnings about this.
- **Missing enemies:** 56 enemies are newer content that isn't in this client's XML, so they are skipped.
- **Missing helper objects:** NR behaviors silently substitute "Pirate" for unknown object ids. The wrappers check first with `Alloy.Known(...)` and disable themselves instead. These are currently disabled:
  - Abyss: AbyssAnchor and AbyssTransition (TossObject, Protect).
  - Shatters: Bridge Closer2/3/4 (Order) and Crystal Tracker (Orbit).
- **Condition effects:** `ConditionEffectBehavior` is a no-op in alloy itself. Here it really applies the effect.
- **Fixed upstream bug:** the Forgotten King (`BehaviorLib.ShattersKing.cs`) transitioned to a state "DrownTransit" that doesn't exist. It now targets "Drown".

**Not yet verified in-game:** the behaviors load and compile, but no boss fights have been played through.

## Gotchas

- Portmaster on this PC answers some DNS lookups. For example, `airsdk.harman.com` was unreachable; the SDK was installed from https://airsdk.dev instead.
- The `RealmTime.ElaspedMsDelta` field name is misspelled upstream. Use it as is.
- `Cooldown` treats a value of 0 as 1000 ms.

## Suggested next steps

1. Play-test the imported bosses, especially Shatters, Lost Halls, Oryx Castle and Abyss, and tune any speeds or projectile mappings that feel wrong.
2. Add the missing helper objects to the XML to re-enable the disabled Abyss and Shatters pieces. Do the same for the 56 skipped enemies if you want them.
3. Play-test combat, dungeons and sound in the browser.
4. Delete `C:\Users\trade\Desktop\pservertest` once you're happy.
