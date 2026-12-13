cask "canvas" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.4"
  sha256 arm:          "6824c7ab83d05717040e773fcd745145cf4a739887b1813e2d74370d0c68507f",
         intel:        "c0cc135d92632c68bfae9864a0ed08388454e2cbb650e29e0f7b83eee1b93159",
         arm64_linux:  "c4bf499f940a81d1914f66b19dd7ff10367f37cd90f3e367ac093be387e46795",
         x86_64_linux: "fed162ee9e538488527e8ccc491ae03a8d274d6e7caed5f91bb5e97c3e147851"

  url "https://github.com/thedavidweng/canvas-cli/releases/download/v#{version}/canvas_#{version}_#{os}_#{arch}.tar.gz"
  name "canvas"
  desc "Agent-friendly CLI for Canvas LMS courses, assignments, and submissions"
  homepage "https://github.com/thedavidweng/canvas-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "canvas"
  generate_completions_from_executable "canvas", "completion"

  zap :not_required
end
