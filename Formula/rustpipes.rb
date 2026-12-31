class Rustpipes < Formula
  desc "Pipes crawl across your terminal, in Rust"
  homepage "https://github.com/Zukioralian/rustpipes"
  url "https://crates.io/api/v1/crates/rustpipes/0.2.1/download"
  sha256 "b4299371681efc837f70aa50c5e5f62a8598ec603e46cb2dab3419964d913c13"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "rustpipes", shell_output("#{bin}/rustpipes --version 2>&1", 1)
  end
end
