class OmniPipes < Formula
  desc "Pipes crawl across your terminal, in Rust"
  homepage "https://github.com/Zukioralian/omni-pipes"
  url "https://crates.io/api/v1/crates/omni-pipes/0.2.0/download"
  sha256 "81d360a7221816efe5990f37df412a73adc02245b2d18573b5db3e20b7bb978e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-pipes", shell_output("#{bin}/omni-pipes --version 2>&1", 1)
  end
end
