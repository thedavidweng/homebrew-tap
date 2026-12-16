cask "sukiru" do
  arch arm: "arm64", intel: "x86_64"

  version "1.25.0"
  sha256 arm:   "6b3b3478144552c53cd36139391dc4aa4b668a66e89715f927a64e667f789993",
         intel: "fa6d36bdba41b4283abebffeff079b1568f63ff0153f3a39e4ea1ab8c2c5d838"

  url "https://github.com/thedavidweng/sukiru/releases/download/v#{version}/Sukiru-#{arch}.dmg"
  name "Sukiru"
  desc "Checks, repairs, and installs skills for coding agents"
  homepage "https://thedavidweng.github.io/sukiru/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Sukiru.app"
  binary "#{appdir}/Sukiru.app/Contents/Helpers/sukiru", target: "sukiru"

  zap trash: [
    "~/Library/Application Support/Sukiru",
    "~/Library/Saved Application State/app.sukiru.savedState",
  ]
end
