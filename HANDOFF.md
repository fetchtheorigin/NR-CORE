# NR-CORE local setup — handoff

State as of 2026-12-03. Everything lives in `C:\Users\trade\Documents\GitHub\NR-CORE`.
The older working copy at `C:\Users\trade\Desktop\pservertest` is no longer used and can be deleted.

## What this is

- **Server:** [cp-nilly/NR-CORE](https://github.com/cp-nilly/NR-CORE), a Realm of the Mad God private server.
  It is C# on .NET Framework 4.6 and has two processes:
  - `bin\server.exe`: the account/HTTP server on `127.0.0.1:8080`.
  - `bin\wServer.exe`: the game server on port `2050`.
- **Database:** Redis, installed as a Windows service on port 6379, which starts with Windows.
- **Client:** NR-27.7.X13 (ActionScript), in `NR-27.7.X13\`. It runs in the AIR runtime (`adl64.exe`) from the AIR SDK in `SDK\AIRSDK_51.5.1`.
- **Imported enemy behaviors:** the enemy behavior library from [Zolmex/alloy-server](https://github.com/Zolmex/alloy-server) is imported and adapted. Details are in the "Alloy behavior import" section below.

## Daily use

1. Run `StartServers.bat`. It opens one window per server; wait about 10 s for wServer to finish loading.
2. Run `NR-27.7.X13\Play.bat`.
3. To stop the servers, close their windows, or run `Stop-Process -Name server, wServer`.

Don't start the servers twice, because the second pair fails on the ports already in use.

Account `account.1` in Redis has `admin 1` and `rank 100`.

## Building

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
- Output goes to `bin\`. Game resources (XML, maps, sprites) are in `bin\resources\`, which came from the community `resources.rar`.

### Client

Run this from `NR-27.7.X13\` (Java needs to be on PATH):

```
java -jar ..\SDK\AIRSDK_51.5.1\lib\mxmlc-cli.jar src\WebMain.as -output=bin-debug\WebMain-debug.swf ^
  -source-path+=src -library-path+=libs -target-player=14.0 -swf-version=15 ^
  -keep-as3-metadata+=Inject,Embed,PostConstruct,ArrayElementType ^
  -debug=true -omit-trace-statements=false
```

Notes:

- Call the jar directly. `mxmlc.bat` breaks arguments that contain `=`.
- Leave out `-load-config` so the default `air-config` is used. With `flex-config` the build fails with "Missing builtin type float".
- `src\flashx\textLayout\formats\VerticalAlign.as` is a small constants shim that I added, because the AIR SDK doesn't ship that class.
- The SWFs that AIR SDK 51 produces do not run in standalone Flash Players (11.9 and 32 both show a blank screen). That is why the client runs through `adl64.exe`, using the descriptor `bin-debug\NRClient-app.xml` (content `WebMain-debug.swf`, 800×600, renderMode direct).

## Repo layout and git

| Path | Tracked? | Notes |
|---|---|---|
| `common\`, `server\`, `wServer\`, … | yes | upstream NR-CORE source |
| `wServer\logic\alloy\` | yes | alloy behavior import (commit `5f53dea`) |
| `Build.bat`, `StartServers.bat`, `HANDOFF.md` | not yet committed | |
| `bin\` (incl. `resources\`) | ignored | build output and game resources |
| `packages\` | ignored | NuGet restore |
| `SDK\` | ignored | AIR SDK, installed by the AIR SDK Manager |
| `tools\` | ignored | `nuget.exe`, reference assemblies, `logs\` |
| `NR-27.7.X13\` | ignored | client; remove its `.gitignore` line to track it |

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
3. Commit `Build.bat`, `StartServers.bat`, the `.gitignore` change and this file.
4. Delete `C:\Users\trade\Desktop\pservertest` once you're happy.
