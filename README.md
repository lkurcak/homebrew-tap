# lkurcak tap

## How do I install these formulae?

`brew install lkurcak/tap/<formula>`

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "lkurcak/tap", trusted: true # trusts everything in this tap
brew "lkurcak/tap/<formula>"
```

Keep the full name: since Homebrew 6, brew loads nothing from a tap you haven't trusted, except a formula you name in full.

## Formulae

- `forge`: Keep a GitHub account's repositories in line with one manifest
- `ghelpr`: CLI tool for working with GitHub pull requests
- `gud`: Interactive git helper
- `ocalc`: Simple calculator implemented in OCaml
- `t-lang`: Small no-GC language built one type-theory concept at a time
- `tend`: Command-line tool for managing and running multiple processes
- `typr`: Small command-line typing game

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
