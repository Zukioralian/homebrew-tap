class OmniHollywood < Formula
  desc "hollywood in one Rust binary"
  homepage "https://github.com/Zukioralian/omni-hollywood"
  url "https://crates.io/api/v1/crates/omni-hollywood/0.10.1/download"
  sha256 "f16690c9a59327abefd20cdb3f0e90976358b9d36e5c68758702fe1b60c7696a"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-hollywood", shell_output("#{bin}/omni-hollywood --version 2>&1", 1)
  end
end
