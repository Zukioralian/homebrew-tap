class Zenbonsai < Formula
  desc "A bonsai tree that grows in your terminal, in Rust"
  homepage "https://github.com/Zukioralian/zenbonsai"
  url "https://crates.io/api/v1/crates/zenbonsai/0.2.1/download"
  sha256 "ede68cf68d3986d4c6f133dd529070981c043c05e781e5930794e63e3d5c9c17"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "zenbonsai 0.2.1", shell_output("#{bin}/zenbonsai --version")
  end
end
