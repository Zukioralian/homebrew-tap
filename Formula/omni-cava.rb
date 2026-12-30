class OmniCava < Formula
  desc "Audio visualizer bars in your terminal, in Rust"
  homepage "https://github.com/Zukioralian/omni-cava"
  url "https://crates.io/api/v1/crates/omni-cava/0.2.0/download"
  sha256 "602c9c9a0c2ac7c34511df0582103fde63c8b4d4eac54c31dfdb957f88606444"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-cava", shell_output("#{bin}/omni-cava --version 2>&1", 1)
  end
end
