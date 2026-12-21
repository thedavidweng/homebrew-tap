cask "pixiv-swiftui" do
  arch arm: "arm64", intel: "x86_64"

  version "0.17.1"
  sha256 arm:   "0d4b2714155b107cea27f59010b55520ff008c69aef9b3cd8aec9e3ba818ae0e",
         intel: "b73bdcb8cfa94ef839fc0383f85bbe6a1a203cc5c6efe240ec696664f8866009"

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
