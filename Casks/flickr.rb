cask "flickr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.3.7"
  sha256 arm:          "9aab75b682c803fa6507df349e342ab9196e3d65fd50404c2ce6efd89fc396f6",
         intel:        "8ce6f6969cfec1a4ff533a026b605f077c5dafe787b09c9042cddd82e1041cb2",
         arm64_linux:  "a27e8e72b90295491b447dc74c4415a7239acbdc5a82063dc05ecea463ce70b3",
         x86_64_linux: "6dd495609366b2bc535f5345ec9ab346bb2045d7f6f77e0d90f04a70f9508ea0"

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
