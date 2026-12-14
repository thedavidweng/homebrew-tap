cask "qualtrics" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.7"
  sha256 arm:          "c41f48177273d36db17e5237f7d31bb681c629377610949bd3cd626284d3138e",
         intel:        "c41f48177273d36db17e5237f7d31bb681c629377610949bd3cd626284d3138e",
         arm64_linux:  "d4db452aa104787fdb4e68d2ebf9c640571b9094632dc17967e5315656ca2fd6",
         x86_64_linux: "e9327a774bc4778c660f60be63c647f13ce5393687bd79be1397382afa9a9fc6"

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
