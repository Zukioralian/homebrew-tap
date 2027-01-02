class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.8/download"
  sha256 "40129819bb59fa8b9793c731567bb40eae1a1042964a0684a777d85262feb9a6"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.8", shell_output("#{bin}/omni-fetch --version")
  end
end
