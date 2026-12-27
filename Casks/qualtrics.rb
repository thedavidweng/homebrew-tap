cask "qualtrics" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.9"
  sha256 arm:          "055888cf032695d52c44e0cea3d32454aebee0c52000b9921f8efa360144f799",
         intel:        "055888cf032695d52c44e0cea3d32454aebee0c52000b9921f8efa360144f799",
         arm64_linux:  "545202142c02d0b130f5f8db91bff5cc862b0c8c60096ce3f6cd23963ef57dee",
         x86_64_linux: "dc804e374893d539fa9ff0d2677d460498d62c9cc37871c21330dcdcb8ffa856"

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
