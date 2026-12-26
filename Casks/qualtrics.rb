cask "qualtrics" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.8"
  sha256 arm:          "608c29747658dbc36d5d601993530cc704d400b306ab67ef3487c87370e5f780",
         intel:        "608c29747658dbc36d5d601993530cc704d400b306ab67ef3487c87370e5f780",
         arm64_linux:  "baee6fc94fd84192133b997c90ef893ba06a9088cb9147e0826be53681ddf3d8",
         x86_64_linux: "f620f6dff3cd4b86e037a904725d2025da7c28409915145b4fcaa0c21fa5af2a"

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
