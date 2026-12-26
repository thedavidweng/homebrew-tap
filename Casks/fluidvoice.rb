cask "fluidvoice" do
  version "1.6.16"
  sha256 "503d6e822555a9bf9bca2cc79818a4460a0329b2b926cc7296901f5414edb3de"

  url "https://github.com/altic-dev/FluidVoice/releases/download/v#{version}/Fluid-oss-#{version}.dmg"
  name "FluidVoice"
  desc "Fast offline dictation app"
  homepage "https://github.com/altic-dev/FluidVoice"

  livecheck do
    url :url
    regex(/^v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sequoia

  app "FluidVoice.app"
end
