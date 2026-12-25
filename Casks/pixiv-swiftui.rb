cask "pixiv-swiftui" do
  arch arm: "arm64", intel: "x86_64"

  version "0.17.2"
  sha256 arm:   "ba9da29c52e9cdc41e816d360361ff475a0395e53cbc26154bba5a8228f53dfc",
         intel: "dca3cb369e2e2080ecb6c79102350c86a6197994e90e8706896085e8a1c46ac6"

  url "https://github.com/Eslzzyl/Pixiv-SwiftUI/releases/download/v#{version}/Pixiv-SwiftUI-#{arch}.dmg"
  name "Pixiv-SwiftUI"
  desc "SwiftUI-based Pixiv third-party client"
  homepage "https://github.com/Eslzzyl/Pixiv-SwiftUI"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pixiv-SwiftUI.app"

  caveats do
    <<~EOS
      This app is currently distributed without Apple notarization.
      If macOS blocks launch after installation, remove quarantine with:
        xattr -rd com.apple.quarantine /Applications/Pixiv-SwiftUI.app
    EOS
  end
end
