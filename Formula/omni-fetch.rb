class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.6/download"
  sha256 "5a8c3c2d44a8c3e2f0b054d8f79f64f73e6265ea5131e2ba7d700bbdcbc43d8b"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.6", shell_output("#{bin}/omni-fetch --version")
  end
end
