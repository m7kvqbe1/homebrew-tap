cask "crate" do
  version "1.29.0-beta"
  sha256 "56b7c5f46fd6ce70cd5c3a0dfa2f869bb78a013c96e226d905e42b4a7dc29589"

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
