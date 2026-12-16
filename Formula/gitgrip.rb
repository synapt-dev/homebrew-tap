class Gitgrip < Formula
  desc "Multi-repo workflow for synchronized branches, linked PRs, and atomic merges"
  homepage "https://synapt.dev/grip"

  url "https://github.com/synapt-dev/grip/archive/refs/tags/v1.6.1.tar.gz"
  sha256 "a4b92174e3466f106f354db45102924a8984bdd4abdf0b97f130fec41ac13e4c"

  license "MIT"

  depends_on "pkg-config" => :build
  depends_on "rust" => :build
  depends_on "openssl@3"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # From 1.6.0 `gr` hands off to gr2 when one is on PATH, so it answers differently by machine;
    # `gr1` is always the gr 1.x CLI.
    assert_match "Multi-repo workflow tool", shell_output("#{bin}/gr1 --help")
    assert_match "gr #{version}", shell_output("#{bin}/gr1 --version")
    assert_predicate bin/"gr", :executable?
  end
end
