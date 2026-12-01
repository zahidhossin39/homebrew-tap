cask "skyshot" do
  version "1.1.1"
  sha256 "0babdec247ed1059d1af071901cb5ae6d3c0b345f3d22e8edc126bd54151b792"

  url "https://github.com/zahidhossin39/SkyShot/releases/download/v#{version}/Sky.Shot_#{version}_universal.dmg"
  name "Sky Shot"
  desc "Screenshot tool with blur, OCR, annotations and a drag-out shelf"
  homepage "https://github.com/zahidhossin39/SkyShot"

  auto_updates true
  depends_on macos: ">= :catalina"

  app "Sky Shot.app"

  # Not notarized yet: without this, macOS blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Sky Shot.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.zaid-hossain.screenshot-app",
    "~/Library/Caches/com.zaid-hossain.screenshot-app",
    "~/Library/WebKit/com.zaid-hossain.screenshot-app",
  ]
end