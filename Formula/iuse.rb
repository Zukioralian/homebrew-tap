class Iuse < Formula
  desc "I USE <DISTRO> BTW: ASCII-art banners for 454 distros and 109 DEs/WMs"
  homepage "https://github.com/Zukioralian/iuse"
  url "https://crates.io/api/v1/crates/iuse/0.2.2/download"
  sha256 "e6404da1693bd9c8e73626ca285f5b9b2ca9580eb734f8e22deec1eb815063d3"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "iuse", shell_output("#{bin}/iuse --version 2>&1", 1)
  end
end
