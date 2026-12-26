cask "flickr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.3.10"
  sha256 arm:          "d27e9fd33ebf7fb918cbcceafb2108f1a0efa9da3435b71e675e1ea8ee55e2f8",
         intel:        "981d72bc08733c3fd18d17b4942407d9924cb3edb3011f5da00f331c4e47eb22",
         arm64_linux:  "ee379353aa353230c8e0260be5c9bf9fd37e204ae14ea9f80f6bfe196a1997a7",
         x86_64_linux: "0af05bb07e2462663e0917d5f2f3f0b78b4fa01d189e596a5771ccdf1194de96"

  url "https://github.com/thedavidweng/flickr-cli/releases/download/v#{version}/flickr_#{version}_#{os}_#{arch}.tar.gz"
  name "flickr"
  desc "Agent-friendly CLI for Flickr photo management, backup, upload, and API access"
  homepage "https://github.com/thedavidweng/flickr-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "flickr"
  generate_completions_from_executable "flickr", "completion"

  zap :not_required
end
