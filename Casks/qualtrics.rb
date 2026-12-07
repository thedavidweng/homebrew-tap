cask "qualtrics" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.5"
  sha256 arm:          "e5af104c620d5460689efacb66923e6121059ff08b0ee8458122da76788b0cbd",
         intel:        "e5af104c620d5460689efacb66923e6121059ff08b0ee8458122da76788b0cbd",
         arm64_linux:  "fd9083604a061954de0f0b2666a810574fc2904f1d604035d4535b40c61133ec",
         x86_64_linux: "47a757cad0ff975700bada60641e3cda9e39a62698918cfde84171ab948634ba"

  on_macos do
    url "https://github.com/thedavidweng/qualtrics-cli/releases/download/v#{version}/qualtrics_darwin_universal.tar.gz"
  end
  on_linux do
    url "https://github.com/thedavidweng/qualtrics-cli/releases/download/v#{version}/qualtrics_linux_#{arch}.tar.gz"
  end

  name "qualtrics"
  desc "Agent-friendly CLI for the Qualtrics survey platform"
  homepage "https://github.com/thedavidweng/qualtrics-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "qualtrics"
  generate_completions_from_executable "qualtrics", "completion",
                                       shell_parameter_format: :cobra,
                                       shells:                 [:bash, :zsh, :fish]

  zap :not_required
end
