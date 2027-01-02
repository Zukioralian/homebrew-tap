class OmniCowsay < Formula
  desc "cowsay in Rust, with the whole herd built in"
  homepage "https://github.com/Zukioralian/omni-cowsay"
  url "https://crates.io/api/v1/crates/omni-cowsay/0.1.0/download"
  sha256 "4948d440dece1d48563a6961fa4c90583190a337c7de35b468b44c2bda51d272"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-cowsay 0.1.0", shell_output("#{bin}/omni-cowsay --version")
  end
end
