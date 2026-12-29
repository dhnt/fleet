# dhnt/fleet

The catalog of agent tools, models, agents and subscription plans that
[bashy](https://github.com/dhnt/bashy) ships. Data only: the code that reads it
is in [yoke](https://github.com/qiangli/yoke) (`pkg/fleet`), which pins one
commit of this repository.

| Folder | One file per |
|---|---|
| `tools/` | agent tool: how to install, start and read it |
| `models/` | model: its name for each tool, limits and band |
| `agents/` | agent: a tool bound to a model |
| `plans/` | subscription a model is billed to |

`seed-bands.txt` records when the model bands were last measured.

## Rules

- An entry that is no longer used gets `retired:`. Its file stays.
- A tool that needs a new output format, login or terminal behaviour needs the
  code in yoke first, then its entry here.
- `SCHEMA` holds the number of the catalog format. Raise it, here and in yoke
  (`CatalogSchema`), when an older bashy would start a tool wrongly because it
  does not know a new field. That bashy then refuses the catalog.
- A tool file holds commands and download addresses. Review it like code.
- Everything here is public: no host names, accounts, addresses or keys.

## Check a change

    ./check.sh

It runs yoke's own catalog tests against the files in this folder. It needs
bashy, which brings its own Go.

## Use a commit without a new bashy

    bashy fleet update COMMIT     # 12 to 40 digits, never a branch or tag
    bashy fleet status
    bashy fleet update --undo

## Releases

A release is a version tag (`v0.1.0`) on a commit of main, set after the checks
pass and a review. Who ran `bashy fleet update --auto on` gets it within a day;
a pre-release (`v0.2.0-rc.1`) and an untagged commit are never taken by
themselves. A bad release is withdrawn with `retract` in `go.mod` and a newer
version; the tag stays.
