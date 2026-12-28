class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.1.1/download"
  sha256 "c20a40d200d85d82a550631ce7e60d49c5e4805fea1be8128f8200e3323ea7dd"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch", shell_output("#{bin}/omnifetch --version 2>&1", 1)
  end
end
