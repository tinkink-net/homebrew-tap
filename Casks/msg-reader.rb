cask "msg-reader" do
  version "1.0.0"
  sha256 "d60ea53ceb0743a8408b975d2a4cefc72c2706f4b8eec6f150fff1a5cab63f32"

  url "https://dl.tink.ink/msg-reader/TinkMsgReader-macOS-arm64.zip"
  name "TinkMsgReader"
  desc "Fast, private desktop app for reading Outlook .msg files locally"
  homepage "https://msg-reader.tinkmail.me/"

  depends_on arch: :arm64
  depends_on macos: ">= :catalina"

  app "TinkMsgReader.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/TinkMsgReader.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/me.tinkmail.tinkmsgreader",
    "~/Library/Caches/me.tinkmail.tinkmsgreader",
    "~/Library/Preferences/me.tinkmail.tinkmsgreader.plist",
    "~/Library/Saved Application State/me.tinkmail.tinkmsgreader.savedState",
  ]
end
