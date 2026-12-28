class OmniCava < Formula
  desc "Audio visualizer bars in your terminal, in Rust"
  homepage "https://github.com/Zukioralian/omni-cava"
  url "https://crates.io/api/v1/crates/omni-cava/0.1.0/download"
  sha256 "0eb4f0af1dc0f56b5426fb95f4db2ec52d6e1cb3ad5d3e77cd762dce7ecf8e24"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-cava", shell_output("#{bin}/omni-cava --version 2>&1", 1)
  end
end
