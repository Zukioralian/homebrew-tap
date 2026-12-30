class OmniBonsai < Formula
  desc "A bonsai tree that grows in your terminal, in Rust"
  homepage "https://github.com/Zukioralian/omni-bonsai"
  url "https://crates.io/api/v1/crates/omni-bonsai/0.2.0/download"
  sha256 "ea325c86164190f040c990126d545d1a0a15605b3c70769c71ad7e53b878c2c5"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-bonsai", shell_output("#{bin}/omni-bonsai --version 2>&1", 1)
  end
end
