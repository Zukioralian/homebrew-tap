class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.7/download"
  sha256 "d2667c3a35cfda5611a185698f96edb5f92c5c15cd0d2a15a26ff8d755b7626b"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.7", shell_output("#{bin}/omni-fetch --version")
  end
end
