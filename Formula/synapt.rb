class Synapt < Formula
  desc "Persistent conversational memory for AI coding assistants"
  homepage "https://synapt.dev"
  url "https://github.com/synapt-dev/recall/archive/refs/tags/v0.31.0.tar.gz"
  sha256 "08e34b636532e0d75d76de641c8f4ab7cd976389b50ccac63a623ee0ede5f0c5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  resource "binary" do
    on_macos do
      url "https://github.com/synapt-dev/recall/releases/download/v0.31.0/synapt-macos-aarch64.tar.gz"
      sha256 "ef703a9ee015f22a0d5d51eee3aaa72d3358057ede92b5fbaeb5af7271595001"
    end
    on_linux do
      url "https://github.com/synapt-dev/recall/releases/download/v0.31.0/synapt-linux-x86_64.tar.gz"
      sha256 "0455292fa4057eb75b3963553fc46fa6e9ce7c7e0d1746977dbc97bfffa265ee"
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
