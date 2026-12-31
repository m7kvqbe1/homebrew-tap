cask "crate" do
  version "0.30.4-beta"
  sha256 "6564d1b06ee43d05e539fa5c2e73ed086d6dc68fefdb2a6337a220ebfc41814b"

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
