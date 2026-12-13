cask "sukiru" do
  arch arm: "arm64", intel: "x86_64"

  version "1.23.0"
  sha256 arm:   "9aa624210ddb01c8df2c2fee70292fb8990c308b5c452edd38f678e67d2ad645",
         intel: "23193a669d0c4000aa07026071c9512c02e67999f2a0dd115f4c37c8384edd9d"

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
