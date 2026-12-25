cask "wiiu-downloader" do
  version "3.5"
  sha256 "2397f8edd9d0d594c4780fd35ce4161e01f8cf2169a9cc11b07885005ce5dc55"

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
