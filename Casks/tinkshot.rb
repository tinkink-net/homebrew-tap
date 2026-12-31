cask "tinkshot" do
  arch arm: "arm64"

  version "1.0.1"
  sha256 "ee11a5744217f4e9d46f7ea6367cf103f80d25eecddd6735df0046da3403e602"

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
