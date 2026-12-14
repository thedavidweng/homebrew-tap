cask "canvas" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.5"
  sha256 arm:          "ebb1c0044b3edad3d68b3cc6ed938b9ba6521b291ca6a804d1f05ca372db800a",
         intel:        "032975a6bcc8a550bafa6ea7bd9f98fb893101c7a844c312d804fb3304a817e7",
         arm64_linux:  "f0093253a2079eb9ec8d3ff7b6f699f35849a7d28f5199a89fd68132e6815ae9",
         x86_64_linux: "981386836c7a4c2e5ba8b26f6a1feb06044c9352e671207b5888828adf5ebac0"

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
