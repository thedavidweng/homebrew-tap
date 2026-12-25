cask "canvas" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.0"
  sha256 arm:          "c943940a8d1090980a4bfe9f160f286764e8f6e5daf9cfaba19198ddda5f09c7",
         intel:        "ba22cc21de891c99ee5155691e6ce962d84db655270b4e9133566b418d48e61c",
         arm64_linux:  "b03bf390291113de09a878a92da8688082d180608e7d58dc53340f1c96d1e6d9",
         x86_64_linux: "d1a34937a4b96357e5a8ee5e352c37eb0a2392235cdb86c01c43c264db92fd4a"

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
