cask "sukiru" do
  arch arm: "arm64", intel: "x86_64"

  version "1.24.0"
  sha256 arm:   "bf38afe2c64b0631b5fea5f278be74af1cfe81dbf5da235e5171a38d1c7775bd",
         intel: "1a9a737ec52ae455f7ac1353419a43f5ab66a44e523ab6741509a672f788df16"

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
