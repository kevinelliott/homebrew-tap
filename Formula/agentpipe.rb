class Agentpipe < Formula
  desc "Orchestrate conversations between multiple AI CLI agents"
  homepage "https://github.com/kevinelliott/agentpipe"
  version "0.6.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.6.0/agentpipe_darwin_arm64.tar.gz"
      sha256 "a4d115b2654dd1389e831d1deba613ad50c47c8b6a7533c4b60ed1d183cf930e"
    else
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.6.0/agentpipe_darwin_amd64.tar.gz"
      sha256 "b1d05c9154fd18dbe64aa67cbe8f66ff3e3c567be7df8c970959ba245f805c16"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.6.0/agentpipe_linux_arm64.tar.gz"
      sha256 "a7975e0e58590d3ebc2d02594b104136f0d65037d0ae671002973f347dea94a8"
    else
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.6.0/agentpipe_linux_amd64.tar.gz"
      sha256 "b5ff3e4bee0695c0ac08fc144a442f65a779110ecbf981f27099027283f7ef44"
    end
  end

  head "https://github.com/kevinelliott/agentpipe.git", branch: "main"
  depends_on "go" => :build if build.head?

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w")
    else
      # Extract the correct binary name from the archive
      bin.install Dir["agentpipe_*"].first => "agentpipe"
    end
  end

  test do
    output = shell_output("#{bin}/agentpipe doctor 2>&1")
    assert_match "AgentPipe Doctor", output
  end
end
