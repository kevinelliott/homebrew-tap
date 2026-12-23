class Alouette < Formula
  desc "Modern internet suite for the terminal, in the spirit of Minuet"
  homepage "https://github.com/kevinelliott/alouette"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.0/alouette-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "a0a77be5ae95aee1204cbc6ee206e625ba6b815b1384d38d1c8a488757669761"
    end
    on_intel do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.0/alouette-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "4e12943f83007b9507e63bbe78143172cd7e72909278eaf32261b363349f54c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.0/alouette-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc580c212afc8915b0b0ed07655232f565450d745e8d72e30731d0c74f77e17d"
    end
    on_intel do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.0/alouette-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dddf4c25a25f78be49c1b4feace6338fa461b4dc7633806dfbe6cc057af065b4"
    end
  end

  def install
    bin.install "alouette"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alouette --version")
    assert_match "Alouette", shell_output("#{bin}/alouette --dump-screen 80x25 about:welcome")
  end
end
