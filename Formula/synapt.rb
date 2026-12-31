class Synapt < Formula
  desc "Persistent conversational memory for AI coding assistants"
  homepage "https://synapt.dev"
  url "https://github.com/synapt-dev/recall/archive/refs/tags/v0.31.3.tar.gz"
  sha256 "749dd385b6d8f44b6b39a0041bfb67e8c86dd5e092eefb239ddef028c5373f71"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  resource "binary" do
    on_macos do
      url "https://github.com/synapt-dev/recall/releases/download/v0.31.3/synapt-macos-aarch64.tar.gz"
      sha256 "6814bb49400c06858d33ba14b87c09e85bcc058374765ac6100e7f95337f3b64"
    end
    on_linux do
      url "https://github.com/synapt-dev/recall/releases/download/v0.31.3/synapt-linux-x86_64.tar.gz"
      sha256 "75337c76d498a30a35e63b4b0a50b498f491fab89fbe4e4cd157bd19b8a15a29"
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
