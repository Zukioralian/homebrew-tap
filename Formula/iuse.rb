class Iuse < Formula
  desc "I USE <DISTRO> BTW: ASCII-art banners for 454 distros and 109 DEs/WMs"
  homepage "https://github.com/Zukioralian/iuse"
  url "https://crates.io/api/v1/crates/iuse/0.2.1/download"
  sha256 "3302154b3cd07e4b635c53544213f47659e65fae60ca7d0d411dee96c6238ec0"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "iuse", shell_output("#{bin}/iuse --version 2>&1", 1)
  end
end
