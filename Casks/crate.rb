cask "crate" do
  version "1.24.0"
  sha256 "4d5c08f98ab6d85ba1f02f956a122995ab2a4299169eb6cb0a2e15113846af85"

  url "https://github.com/m7kvqbe1/crate/releases/download/v#{version}/Crate_aarch64.dmg"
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
