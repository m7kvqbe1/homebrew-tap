cask "crate" do
  version "1.20.0"
  sha256 "85c3b1089c4355ff06b9a9fc16789f534f902630b2c656954f01e0ec68ddd4a7"

  url "https://github.com/m7kvqbe1/crate/releases/download/v#{version}/Crate_aarch64.dmg",
      verified: "github.com/m7kvqbe1/crate/"
  name "Crate"
  desc "Sort a DJ library into crates by sound and mix them"
  homepage "https://cratemix.app/"

  livecheck do
    url :url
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
