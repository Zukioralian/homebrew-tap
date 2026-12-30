class OmniIuse < Formula
  desc "I USE <DISTRO> BTW — ASCII-art banners for 454 distros and 109 DEs/WMs"
  homepage "https://github.com/Zukioralian/omni-iuse"
  url "https://crates.io/api/v1/crates/omni-iuse/0.2.0/download"
  sha256 "6927efa9ee9d215cef9f42406053e8184af2bcb99c27ac7cd7d06e7ce472f010"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-iuse", shell_output("#{bin}/omni-iuse --version 2>&1", 1)
  end
end
