class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.0/download"
  sha256 "225bdd2c00c8d2b310f06462489c3171f86a30ef1cfb8b942a79145c9a96147a"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.0", shell_output("#{bin}/omni-fetch --version")
  end
end
