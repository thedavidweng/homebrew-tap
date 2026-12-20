cask "wiiu-downloader" do
  version "3.3"
  sha256 "938c8f17bb9cb61e469301dbb5014ba20c2d5788e6ab3596aaab93c86c73e6b2"

  url "https://github.com/Xpl0itU/WiiUDownloader/releases/download/v#{version}/WiiUDownloader-macOS-Universal.dmg"
  name "WiiUDownloader"
  desc "Download Wii U games, updates, DLC and demos from Nintendo's servers"
  homepage "https://github.com/Xpl0itU/WiiUDownloader"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "WiiUDownloader.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-rd", "com.apple.quarantine", "{{appdir}}/WiiUDownloader.app"]
  end

  zap trash: [
    "~/Library/Application Support/WiiUDownloader",
    "~/Library/Caches/com.Xpl0itU.WiiUDownloader",
    "~/Library/Preferences/com.Xpl0itU.WiiUDownloader.plist",
    "~/Library/Saved Application State/com.Xpl0itU.WiiUDownloader.savedState",
  ]
end
