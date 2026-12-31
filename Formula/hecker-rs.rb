class HeckerRs < Formula
  desc "hollywood in one Rust binary"
  homepage "https://github.com/Zukioralian/hecker-rs"
  url "https://crates.io/api/v1/crates/hecker-rs/0.10.2/download"
  sha256 "6c1692b4942e82c2a4ae7ebb64aa877414ea74f50483780593fd62f7a49b0707"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "hecker-rs", shell_output("#{bin}/hecker-rs --version 2>&1", 1)
  end
end
