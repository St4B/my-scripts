# my-scripts

A collection of shell scripts for people who are too lazy to type the full command but not lazy enough to automate it properly.

## Scripts

### `ide`

Opens the right IDE for whatever project you stumbled into.

```
Android project  →  Android Studio  (because suffering needs a GUI)
Node project     →  VS Code         (you hipster)
Anything else    →  IntelliJ IDEA   (the safe default for the indecisive)
```

Just `cd` into a project and run `ide`. The script will figure it out. You're welcome.

### `install.sh`

Symlinks the scripts into `~/bin` so you can run them from anywhere.

```bash
./install.sh
```

It will ask which scripts you want to install. You can say `a` for all of them, or pick numbers like you're ordering at a diner. It also adds `~/bin` to your `PATH` if it isn't already there, because it's thoughtful like that.

### `dclean`

Removes stopped containers, dangling images, and unused volumes. Shows a summary first and asks before doing anything.

```bash
dclean
```

### `my-scripts`

Lists all installed scripts with their descriptions.

```bash
my-scripts
```

### `co`

Interactively checkout a local branch from a numbered list. Optionally pass a filter to narrow it down.

```bash
co              # shows all branches
co feat         # filters to branches containing "feat"
```

### `fclean`

Removes all empty directories recursively from the current directory. Lists them first and asks before deleting.

```bash
fclean
```

### `jfmt`

Beautifies JSON from a file, inline string, or stdin.

```bash
jfmt          # reads from clipboard
jfmt file.json
cat file.json | jfmt
```

### `ktjson`

Parses a Kotlin data class and outputs a JSON skeleton with sensible defaults per type.

```bash
ktjson          # reads from clipboard
ktjson User.kt
cat User.kt | ktjson
```

Type mappings: `Int/Long` → `0`, `Double/Float` → `0.0`, `String` → `""`, `Boolean` → `false`, `List/Set` → `[]`, `Map` → `{}`, nullable → `null`, unknown types → `{}`.

### `uuid`

Generates a UUID, prints it, and copies it to clipboard.

```bash
uuid
```

### `mkcd`

Creates a directory and immediately lands you inside it.

```bash
mkcd src/new-module
```

### `gclean`

Deletes all local branches already merged into main. Shows the list first and asks before touching anything.

```bash
gclean
```

### `port`

Kills whatever is running on a given port. No `lsof | awk | xargs` archaeology required.

```bash
port 8080
```

### `pr`

Opens the GitHub PR for the current branch in the browser. If no PR exists yet, offers to create a draft one.

```bash
pr
```

Requires the `gh` CLI.

## Setup

```bash
git clone <this-repo>
cd my-scripts
./install.sh
source ~/.zshrc
```

That's it. Four commands. If that feels like too many, maybe scripting isn't for you.
