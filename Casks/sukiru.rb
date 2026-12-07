cask "sukiru" do
  arch arm: "arm64", intel: "x86_64"

  version "1.22.0"
  sha256 arm:   "7cd24c6904390d4034f10f5afb8f9df08d71de8f0894c67bac6c3642ad180469",
         intel: "970d7e8c285627745679da551b83f4e7570844f7972842d5407645ec633dc898"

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
