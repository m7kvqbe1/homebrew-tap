# m7kvqbe1/tap

Homebrew casks for [Crate](https://cratemix.app/), the Mac app that sorts a DJ library into crates by sound and mixes them.

```sh
brew tap m7kvqbe1/tap
brew trust --cask m7kvqbe1/tap/crate
brew install --cask m7kvqbe1/tap/crate
```

Homebrew only loads casks from taps outside its own once you trust them; the second line trusts this one cask, not the whole tap.

Crate installs its own new versions, so `brew upgrade` leaves it alone; `brew upgrade --greedy` moves it to the latest release too.

The cask follows Crate's releases by itself: a daily workflow moves it to the newest version and checks the DMG against its SHA-256.

Problems with Crate itself go to [m7kvqbe1/crate](https://github.com/m7kvqbe1/crate/issues).
