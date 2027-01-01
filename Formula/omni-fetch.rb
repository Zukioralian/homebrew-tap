class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.4/download"
  sha256 "68691d0c7c5a330c88b279a3965abbf27e0cba5ab039293763be2e91c0ee0887"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.4", shell_output("#{bin}/omni-fetch --version")
  end
end
