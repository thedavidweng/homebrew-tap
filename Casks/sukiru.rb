cask "sukiru" do
  arch arm: "arm64", intel: "x86_64"

  version "1.25.1"
  sha256 arm:   "51fe1b35fe6dcda26e20f6c717b0974c594076fd53cec2756f5db9771bbce18c",
         intel: "590c050432b357fcff794c03e12e85a3fe331dd91876317dc03dd170205299d2"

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
