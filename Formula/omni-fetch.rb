class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.1/download"
  sha256 "e2e2a1ec85183bf857eb3fbea30b873e2701ff34119f9eef8cc548d6a56afb14"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.1", shell_output("#{bin}/omni-fetch --version")
  end
end
