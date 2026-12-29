# A Shared Space

A camp at night: a fire, a notice board, a hut with two rooms, and supplies hidden in one of three crates. It is all data and one script, and uses nothing but `sg.shared.capability.scene.v1`.

| File | |
| --- | --- |
| `shared-core.toml` | The node and its Space, `camp` |
| `hosting.toml` | The same scene, offered to creators on a Platform's website |
| `scene/scene.toml` | The ground, the hut, and the objects. [Describing a scene](https://docs.sharedgalaxies.org/spaces/scenes/) explains every line |
| `scene/client/` | Made-up client files for the field. No player's client has them |
| `scripts/camp/` | The game. `rules.json` has the finds and the pause between two rounds. [Scripting a Shared Space](https://docs.sharedgalaxies.org/spaces/scripting/) explains the rest |
| `try.txt` | Two simulated visitors who search the camp |

## Check it and try it

```sh
shared-core config check shared-core.toml --hosting hosting.toml
shared-core space try shared-core.toml camp --script try.txt
shared-core space try shared-core.toml camp          # type the actions yourself
```

The check warns that `shared-core.toml` has no key yet and that the field is made up. `shared-core space actions` lists what visitors can be made to do.

## Make it your own

- **Objects** are `[[object]]` entries. `shared-core scene catalogue crate` finds templates that clients of the classic game have, and `shared-core scene check scene/scene.toml` says what is wrong or unknown.
- **The script** takes every object with `data = { hides = true }` for a crate, so another crate needs only an entry in the scene.
- **Modules** of other people go into `[[modules]]` with their path, and into the Space's `uses`. `sg.server.script.kit.v1` in [`SharedGalaxies/core`](https://github.com/SharedGalaxies/core/tree/main/modules/kit) has questions with a time limit and parties.
- **Names**: `space_id` is part of every visit token, so choose it before you invite anyone.

## Before real players come

The field exists only for simulated visitors. Choose one of these for players:

1. **Indoors, the quick way.** Give the Space `builtin_fixture = "classic-cantina"` in place of `scene_path`. Every classic client has that cantina. The camp's script looks for the notice board and crates of its scene, so `scene.spawn` them, or begin with a script of your own.
2. **A world that players have.** Extract the terrain, its environment table and the buildings from a game client, and name their folder in `files`. Name the terrain in `[world]`, and give the ground its real heights with `shared-core scene ground`. Only players whose client has exactly this terrain can enter.
3. **A world of your own.** Build the terrain with the game's tools, make an asset pack of it with `shared-core assets build`, and name the pack in `[world]`. Players install or stream it. [Asset packs](https://docs.sharedgalaxies.org/spaces/asset-packs/) has the steps.

[Scenes](https://docs.sharedgalaxies.org/spaces/scenes/) has the rules for terrains. Then put the public key of your galaxies into `shared-core.toml` and go on with [Deployment & Hosting](https://docs.sharedgalaxies.org/spaces/deployment/).
