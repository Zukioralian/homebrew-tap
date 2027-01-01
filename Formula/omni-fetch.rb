class OmniFetch < Formula
  desc "System information in the terminal, fast"
  homepage "https://github.com/Zukioralian/omni-fetch"
  url "https://crates.io/api/v1/crates/omni-fetch-rs/0.2.3/download"
  sha256 "505205832ae2158e442502bb3babf4db87f801401503fb088969ee4655164f7b"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "omni-fetch 0.2.3", shell_output("#{bin}/omni-fetch --version")
  end
end
