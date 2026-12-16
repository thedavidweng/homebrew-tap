cask "fluidvoice" do
  version "1.6.15"
  sha256 "4abc0e150f6b6f80279bac6c1a64fa523ebc0e3bcbb1c692621a4b6b5853da19"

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
