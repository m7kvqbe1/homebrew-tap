cask "crate" do
  version "0.31.0-beta"
  sha256 "ff011c73cf38ae2af78afc3f836a27919fe4f223ef9edfdfefd7d811e66ae58e"

  url "https://github.com/m7kvqbe1/crate/releases/download/v#{version}/Crate_aarch64.dmg"
  name "Crate"
  desc "Sort a DJ library into crates by sound and mix them"
  homepage "https://cratemix.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-beta)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Crate.app"

  zap trash: [
    "~/Library/Application Support/Crate",
    "~/Library/Caches/uk.co.crate.desktop",
    "~/Library/WebKit/uk.co.crate.desktop",
  ]

  caveats <<~EOS
    The first launch downloads Crate's engine (about 1 GB).

    `brew uninstall --zap` leaves your library in ~/.crate and your
    Discogs token in ~/.config/discogs/token. See
      https://cratemix.app/docs/help/uninstalling.html
  EOS
end
