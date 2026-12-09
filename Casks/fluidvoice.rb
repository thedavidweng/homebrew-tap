cask "fluidvoice" do
  version "1.6.14"
  sha256 "33c7a80dd9438dae08d685c6a7d354959a805201afaec67bee8a3811ad7e68c0"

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
