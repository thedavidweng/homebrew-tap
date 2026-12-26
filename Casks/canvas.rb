cask "canvas" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.1"
  sha256 arm:          "aa8379516f408b4d4c2007324c73b8ca33a7898972a94d03a5d44b6d331a9e65",
         intel:        "03e78d2a8cf940f995ab9a393f706409a9ad7f2e5f6d7bf57303454fddede58a",
         arm64_linux:  "590d88b2da6c52cf8fdaf4199936eb6fc3e51f5e6605ec92dc9b92de693e7ede",
         x86_64_linux: "451bf001979628f2a387944d1b61419253a7b16e27c1c8e620b0f9fe12d15ce3"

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
