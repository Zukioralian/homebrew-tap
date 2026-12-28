class OmniBonsai < Formula
  desc "A bonsai tree that grows in your terminal, in Rust"
  homepage "https://github.com/Zukioralian/omni-bonsai"
  url "https://crates.io/api/v1/crates/omni-bonsai/0.1.0/download"
  sha256 "cf57fac370046c08d8dd7010468b4e18d975294dafeaea6a4b5ccbecd2b59135"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-bonsai", shell_output("#{bin}/omni-bonsai --version 2>&1", 1)
  end
end
