class CavaRs < Formula
  desc "Audio visualizer bars in your terminal, in Rust"
  homepage "https://github.com/Zukioralian/cava-rs"
  url "https://crates.io/api/v1/crates/cava-rs/0.2.1/download"
  sha256 "e2fb16ea7682c7b4d4e0bd2abbc39d43e7375e79123ce1e28f0a05fb4c310e8d"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "cava-rs 0.2.1", shell_output("#{bin}/cava-rs --version")
  end
end
