# Shared Galaxies — Space Templates

Starter templates for building **Shared Spaces** and reusable **Script Modules** for [Shared Galaxies](https://sharedgalaxies.org). Copy a folder out of this repository, customize it locally, and test it offline with `shared-core` before hosting it for players.

## Templates

| Folder | What it gives you |
| --- | --- |
| [`space/`](space/README.md) | A complete Shared Space: outdoor scene (`scene.toml`), Luau game script, `hosting.toml`, `shared-core.toml`, and simulated visitor script (`try.txt`) |
| [`community-module/`](community-module/README.md) | A reusable Luau Script Module (`community.<you>.server.script.<name>.v1`) that any Space can import and extend |

## Quickstart (offline, no game server required)

Install or build `shared-core` from [`SharedGalaxies/core`](https://github.com/SharedGalaxies/core), then run either template locally:

```sh
cd space
shared-core config check shared-core.toml --hosting hosting.toml
shared-core space try shared-core.toml camp --script try.txt --seed 42
```

```sh
cd community-module
shared-core config check shared-core.toml --hosting hosting.toml
shared-core space try shared-core.toml quiz-night --script try.txt --seed 42
```

## Documentation

- [Space Quickstart](https://docs.sharedgalaxies.org/spaces/quickstart/)
- [Describing Scenes](https://docs.sharedgalaxies.org/spaces/scenes/)
- [Scripting Shared Spaces (Luau)](https://docs.sharedgalaxies.org/spaces/scripting/)
- [Modules & Capabilities](https://docs.sharedgalaxies.org/spaces/modules-and-capabilities/)
- [Asset Packs](https://docs.sharedgalaxies.org/spaces/asset-packs/)
- [Testing Locally](https://docs.sharedgalaxies.org/spaces/testing-locally/)

## License

Licensed under the [MIT License](LICENSE).

Shared Galaxies is a free, non-commercial fan project. It is not affiliated with, endorsed by, or sponsored by Lucasfilm Ltd., The Walt Disney Company, or Daybreak Game Company.
