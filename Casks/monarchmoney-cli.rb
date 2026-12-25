cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.13.2"
  sha256 arm:          "bec9c1fd7ae491e7150b3c5d8042c2872bfea5e944ef84b01bdc63cb7b925a26",
         intel:        "97f4ad111f181a9d573749ac74d22c1f3ee5959e6c49263e9ed883872e809865",
         arm64_linux:  "06d00a7087b558562ca1cd74dfe7a2d17d5c3ac264c237d3c4d09053dd6c90e2",
         x86_64_linux: "62ceda22cb5be444b83c07ccf6608f52a6d820505f0fb25bd121bf7c8c140c20"

  url "https://github.com/thedavidweng/monarchmoney-cli/releases/download/v#{version}/monarch_#{os}_#{arch}.tar.gz"
  name "monarchmoney-cli"
  desc "Local, agent-friendly CLI for Monarch Money"
  homepage "https://github.com/thedavidweng/monarchmoney-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "monarch"

  zap :not_required
end
