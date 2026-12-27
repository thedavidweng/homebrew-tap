cask "canvas" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.2"
  sha256 arm:          "69fae12df4edac6b2f991d51d39dcd6d642005e968bc336a4b13f6a3813ca466",
         intel:        "d9a698a66840ce3f54d057a741355f2d6d2429eaadb8195f54288a2455ce315d",
         arm64_linux:  "989a3bc035a8371883a5bc7db0c66d27d27132bdf41e65a7692880e3446451e5",
         x86_64_linux: "467788dd3f4d526f74d5af183ac0cf47951182890bc866ee3ea032b3b2ee8d5b"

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
