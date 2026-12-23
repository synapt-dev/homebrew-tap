class Synapt < Formula
  desc "Persistent conversational memory for AI coding assistants"
  homepage "https://synapt.dev"
  url "https://github.com/synapt-dev/recall/archive/refs/tags/v0.30.2.tar.gz"
  sha256 "09102e0aec327ebad3fbf26567253ebced703d78139d3e867e44d5d1002fa0a3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  resource "binary" do
    on_macos do
      url "https://github.com/synapt-dev/recall/releases/download/v0.30.2/synapt-macos-aarch64.tar.gz"
      sha256 "b25e09a8776536e9ed434a44a25e0f054ec23e6f68dd8e9ad8638bb3fe2a0185"
    end
    on_linux do
      url "https://github.com/synapt-dev/recall/releases/download/v0.30.2/synapt-linux-x86_64.tar.gz"
      sha256 "7a27c2e31bde9f46ef2ab27946951c8f1d6a960b82b988fc7c905b05f1be1b1e"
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
