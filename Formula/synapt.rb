class Synapt < Formula
  desc "Persistent conversational memory for AI coding assistants"
  homepage "https://synapt.dev"
  url "https://github.com/synapt-dev/recall/archive/refs/tags/v0.31.2.tar.gz"
  sha256 "ecb6502ca04675dd85fbf6dffceb02a3024b2a1b1648d8a6c4e1893ddf836868"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  resource "binary" do
    on_macos do
      url "https://github.com/synapt-dev/recall/releases/download/v0.31.2/synapt-macos-aarch64.tar.gz"
      sha256 "e6efe1b1a89a122537526d6acddd1e9625e5ace001daf387ed40f33a08878f5e"
    end
    on_linux do
      url "https://github.com/synapt-dev/recall/releases/download/v0.31.2/synapt-linux-x86_64.tar.gz"
      sha256 "1370d32c504de1ae1bb2b55f50aba16ec398ec64fff06f478afc0aaf05c42f30"
    end
  end

  def install
    resource("binary").stage do
      bin.install "synapt"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synapt --version")
  end
end
