class Inkdown < Formula
  desc "Convert documents to Markdown, in Rust"
  homepage "https://github.com/Zukioralian/inkdown"
  url "https://crates.io/api/v1/crates/inkdown/0.1.0/download"
  sha256 "691a82fd8d204f8b960bf989d6219c7e80919b4a34941dd78cb5354cc5722087"
  license "MIT"
  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "inkdown 0.1.0", shell_output("#{bin}/inkdown --version")
  end
end
