class Alouette < Formula
  desc "Modern internet suite for the terminal, in the spirit of Minuet"
  homepage "https://github.com/kevinelliott/alouette"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.1/alouette-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "5ecf2b7b1190dbb55c46dedd311060daf7b918a87f9491638fe1aa257020c62a"
    end
    on_intel do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.1/alouette-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "3fa0cfb7c391e2bc33fe4439300ed2c1b3beb163ccf9590780a81ca4a46b809b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.1/alouette-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e8ce8f423610de6b675c267f457595c5ac7ddbc7779d9154ff1981700cf270a"
    end
    on_intel do
      url "https://github.com/kevinelliott/alouette/releases/download/v1.0.1/alouette-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6b5aee4d83d4f595df9a667c9dbb517618042a7e1ae78d6838f76eaf8cccc3d"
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
