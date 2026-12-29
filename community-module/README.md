# A community Script Module

A quiz that works in any Shared Space. Whoever uses its terminal gets a question with three answers and has 30 seconds for it. It runs on the Shared Core, so no galaxy has to install or support anything for it.

| File | |
| --- | --- |
| `module.toml` | The ID, what it uses, and which script starts with the Space |
| `quiz.luau` | The quiz. Its head lists what other packages can hear and decide |
| `lib/deck.luau` | A helper that the quiz imports |
| `data/questions.tab` | The questions, in the format of the game's own tables |
| `options.json` | What creators can set, with the defaults |
| `shared-core.toml`, `try.txt` | A Space to try it in, and a visitor who does |
| `hosting.toml` | How a node offers the module and its options to creators |

## Try it

```sh
shared-core config check shared-core.toml --hosting hosting.toml
shared-core space try shared-core.toml quiz-night --script try.txt
```

## Make it your own

1. Replace `community.yourname.server.script.quiz.v1` in `module.toml`, `shared-core.toml` and `hosting.toml`. `yourname` is your handle, and `quiz` what the module is.
2. Keep `v1` for as long as Spaces that use the module go on working. A change that breaks them, such as an event or question that is gone, is a `v2` with a folder of its own.
3. List what the module cannot do without by importing it. `shared-core config check` prints what that asks of visitors. What only improves it belongs in `uses_optional`, with a `visitor:supports(...)` around its use.

Another package can change the quiz without touching it:

```lua
-- Everything counts double tonight.
space.decide("community.yourname.server.script.quiz.v1/points", function(question)
	return question.data.points * 2
end)
```

A node that hosts the module needs this folder, one `[[modules]]` entry, and the ID in the `uses` of a Space. A scene can place the terminal itself, as an object with the id `quiz_terminal`. [Scripting a Shared Space](https://docs.sharedgalaxies.org/spaces/scripting/) has everything that scripts can do.
