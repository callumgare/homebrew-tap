# Callumgare Tap

Homebrew formulae for Callum Gare's projects.

| Package | What it is | Install |
| --- | --- | --- |
| [wrappa](https://wrappa.cals.cafe) | Builds macOS apps from `.wap` files | `brew install callumgare/tap/wrappa` |

## How do I install packages?

Give the package's fully qualified name:

```sh
brew install callumgare/tap/<package>
```

Homebrew taps the repository on the way, and nothing else is needed.

### Why the fully qualified name: tap trust

Homebrew doesn't trust packages from a tap outside its own by default.
Installing by the fully qualified name trusts that one package, and only it.
After `brew tap callumgare/tap`, a short name (`brew install wrappa`) is
refused until you trust the package yourself:

```sh
brew trust --formula callumgare/tap/<package>
```

Trusting the whole tap (`brew trust callumgare/tap`) works too, but it
trusts every package added to it later as well.

In a `brew bundle` `Brewfile`, trust each package on its own line:

```ruby
tap "callumgare/tap"
brew "callumgare/tap/<package>", trusted: true
```

## How packages are updated

Each project's release workflow sends its new version to this tap's
[`bump` workflow](.github/workflows/bump.yml), which updates the package's
file, installs and tests it, and pushes the change. A new package is added by
hand, in a pull request.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
