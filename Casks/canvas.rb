cask "canvas" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.3"
  sha256 arm:          "8d73f93c42f00d933e19dc4a01630ce8771fc608625b94ee2f664aab8733ad1a",
         intel:        "4b25ac02135064a5358bc06ed7b7dd64088c2f58408d8b036f340495521b1161",
         arm64_linux:  "82073a189a892fa3e44129d407bc1aa653081c341fe8e0bb01396651e8a041f0",
         x86_64_linux: "b33e7872a773412ea78a78189b084f0a21639026c3e7e3b0d56e94ecb1d7dbed"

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
