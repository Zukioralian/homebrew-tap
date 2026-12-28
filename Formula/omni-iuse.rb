class OmniIuse < Formula
  desc "I USE <DISTRO> BTW banners for 432 distros"
  homepage "https://github.com/Zukioralian/omni-iuse"
  url "https://crates.io/api/v1/crates/omni-iuse/0.1.0/download"
  sha256 "ac518660620d7ba1bd0d5e8c343b002c0967d8eab73ce3485a0ce3a5b30fbcf8"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-iuse", shell_output("#{bin}/omni-iuse --version 2>&1", 1)
  end
end
