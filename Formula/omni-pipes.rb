class OmniPipes < Formula
  desc "Pipes crawl across your terminal, in Rust"
  homepage "https://github.com/Zukioralian/omni-pipes"
  url "https://crates.io/api/v1/crates/omni-pipes/0.1.0/download"
  sha256 "bd46027b078eff578df80af2f05be0ac7a3a4dad9441826fd0b57b8719b65436"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-pipes", shell_output("#{bin}/omni-pipes --version 2>&1", 1)
  end
end
