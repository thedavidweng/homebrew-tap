cask "qualtrics" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.6"
  sha256 arm:          "e8282325ff226d6445c7e4f1a1f37411695a88d2805a1b39156337bcd21b6f24",
         intel:        "e8282325ff226d6445c7e4f1a1f37411695a88d2805a1b39156337bcd21b6f24",
         arm64_linux:  "2bfbec5dec2b4aad03e8be486d10b9824e2de9f2c3ef8cd6a1c24c9f1cec8f02",
         x86_64_linux: "7be32fe9bbe5d99c4e188209ff6ce43a3892d8f0616961b659d37c8dc530452f"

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
