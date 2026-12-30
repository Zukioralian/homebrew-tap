class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.2/download"
  sha256 "3fe9a3bf7c0b89375a37be7e786b215d13de94029e2b51e34564d6acecaf3b5d"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.2", shell_output("#{bin}/omni-fetch --version")
  end
end
