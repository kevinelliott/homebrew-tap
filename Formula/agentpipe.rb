class Agentpipe < Formula
  desc "Orchestrate conversations between multiple AI CLI agents"
  homepage "https://github.com/kevinelliott/agentpipe"
  version "0.7.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.7.0/agentpipe_darwin_arm64.tar.gz"
      sha256 "d7e53c6dba5f7d931423f7684127395a9f5dce7ed8387cb1cef5f6a1c3598805"
    else
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.7.0/agentpipe_darwin_amd64.tar.gz"
      sha256 "daf4e868565486f21b53f34a2eaf9675088bac4308d61331104c57c369592ecf"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.7.0/agentpipe_linux_arm64.tar.gz"
      sha256 "84e2b9a930367bab501efc87631f52874df9c55e91e6782e10a3f0f8d30675eb"
    else
      url "https://github.com/kevinelliott/agentpipe/releases/download/v0.7.0/agentpipe_linux_amd64.tar.gz"
      sha256 "de87ecac89d495c63550de8bb33399198258d1280d07c153c25c8e5f1fdcce79"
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
