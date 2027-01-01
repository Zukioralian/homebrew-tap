class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.5/download"
  sha256 "2d26185214069d48d639c5130db022e6a5a9f57dfabed6c687291b3d2115eb36"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.5", shell_output("#{bin}/omni-fetch --version")
  end
end
