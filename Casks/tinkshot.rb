cask "tinkshot" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "0b6c84d482954d3f7152d1415b4952db12eda7f7af1d3a408bcd21e736694408"

  url "https://dl.tink.ink/tinkshot/tinkshot-#{version}-#{arch}.dmg"
  name "TinkShot"
  desc "Fast, lightweight macOS screenshot & annotation utility"
  homepage "https://tinkshot.tink.ink"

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
