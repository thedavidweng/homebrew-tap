cask "pixiv-swiftui" do
  arch arm: "arm64", intel: "x86_64"

  version "0.17.0"
  sha256 arm:   "ece91b95ac4b97fd75ae90f495e8996dc267d86c973bf6dc59a359e1b0f154b0",
         intel: "c39a8fb8b5853d8525a13e36a3db8baf9d6c27bc4276fd194d80c930e7242f6f"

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
