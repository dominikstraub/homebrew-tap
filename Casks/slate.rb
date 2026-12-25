cask "slate" do
  version "1.5.0"
  sha256 "3b2cd5656c5c4713247906995d9d985b242a66639300a5a38b3d8199058febe3"

  url "https://github.com/dominikstraub/slate/releases/download/v#{version}/Slate.dmg"
  name "Slate"
  desc "Keyboard-driven window manager"
  homepage "https://github.com/dominikstraub/slate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Slate.app"

  uninstall quit:       "com.slate.Slate",
            login_item: "Slate"

  zap trash: [
    "~/Library/Application Support/com.slate.Slate",
    "~/Library/Caches/com.slate.Slate",
    "~/Library/HTTPStorages/com.slate.Slate",
    "~/Library/HTTPStorages/com.slate.Slate.binarycookies",
    "~/Library/Preferences/com.slate.Slate.plist",
    "~/Library/Saved Application State/com.slate.Slate.savedState",
  ]
end
