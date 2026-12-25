cask "skyshot" do
  version "1.7.2"
  sha256 "a2497fea5ee1e1f175c8def76652b3d15d04fe2643751c6058801b5f6ba9c603"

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