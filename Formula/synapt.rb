class Synapt < Formula
  desc "Persistent conversational memory for AI coding assistants"
  homepage "https://synapt.dev"
  url "https://github.com/synapt-dev/recall/archive/refs/tags/v0.30.1.tar.gz"
  sha256 "3828238ef4d9f0a8ac41becb7ba3c42ff3d7f6eff9a1352193109a3e3abd2586"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  resource "binary" do
    on_macos do
      url "https://github.com/synapt-dev/recall/releases/download/v0.30.1/synapt-macos-aarch64.tar.gz"
      sha256 "887492627dd84e31094a7c80274ca91ad3f0327da599d2c250a2623991d56fc1"
    end
    on_linux do
      url "https://github.com/synapt-dev/recall/releases/download/v0.30.1/synapt-linux-x86_64.tar.gz"
      sha256 "5308e68689e38a8d3501216eb6c1a3f18640f931e677cc9e141e6c79758c6fdc"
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
