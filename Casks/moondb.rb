cask "moondb" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "f4dec904f45e7a4028726d59893513037a86ee2c9cba4c60a27b48d2179781bf"

  url "https://dl.tink.ink/moondb/MoonDB-#{version}-#{arch}.dmg"
  name "MoonDB"
  desc "MySQL, PostgreSQL and SQLite database GUI"
  homepage "https://moondb.tink.ink/"

  depends_on arch: :arm64

  app "MoonDB.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MoonDB.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/MoonDB",
    "~/Library/Caches/ink.tink.moondb",
    "~/Library/Preferences/ink.tink.moondb.plist",
    "~/Library/Saved Application State/ink.tink.moondb.savedState",
  ]
end