cask "tinkshot" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "0d1ec57a2dffae1e799f18c0050923f78a445f0f0af36001f4de86cd1b02902d"

  url "https://dl.tink.ink/tinkshot/tinkshot-#{version}-#{arch}.dmg"
  name "TinkShot"
  desc "Fast, lightweight macOS screenshot & annotation utility"
  homepage "https://github.com/tinkink-net/tinkshot"

  depends_on arch: :arm64

  app "TinkShot.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/TinkShot.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/tinkshot",
    "~/Library/Preferences/com.tinkink.tinkshot.plist",
    "~/Library/Saved Application State/com.tinkink.tinkshot.savedState",
  ]
end
