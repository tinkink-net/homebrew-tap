cask "tinktime" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "b9eb592eb431a6a5a4fb255b98f3d49231839ffa19004c6fa256d85ec5505fdc"

  url "https://dl.tink.ink/tinktime/tinktime-#{version}-#{arch}.dmg"
  name "TinkTime"
  desc "Quiet macOS desktop clock, timer, countdown & alarm utility"
  homepage "https://time.ci/desktop"

  depends_on arch: :arm64

  app "TinkTime.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/TinkTime.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/TinkTime",
    "~/Library/Preferences/com.tinkink.tinktime.plist",
    "~/Library/Saved Application State/com.tinkink.tinktime.savedState",
  ]
end
