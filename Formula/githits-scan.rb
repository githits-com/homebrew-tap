class GithitsScan < Formula
  desc "Generate SBOMs, audit dependencies, and check licenses"
  homepage "https://github.com/githits-com/githits-scan"
  url "https://github.com/githits-com/githits-scan/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "432916be5a81e33b9fb0ecd91e2fbcc24e95e714cc12f9cb8152daba7fa9ab13"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/githits-com/homebrew-tap/releases/download/githits-scan-0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a777ccbd346d603ecef674cd4517526785f57daaebb10ba823d82842ada6e24a"
    sha256 cellar: :any,                 arm64_linux:   "b4258a669cc43fa0de4228565bb8cac35cdd78c48e9307e506c6d10117b74605"
    sha256 cellar: :any,                 x86_64_linux:  "7167c5ed3ea0ab0e3ab77693fe5ca93cf604f2f966811473f8c25d740affb1e3"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/githits-scan --version")
    (testpath/"Cargo.lock").write("version = 4\n")
    inventory = JSON.parse(shell_output("#{bin}/githits-scan detect --json #{testpath}"))
    assert_equal "Cargo.lock", inventory.fetch("lockfiles").first.fetch("path")
    assert_equal "rust", inventory.fetch("lockfiles").first.fetch("ecosystem")
  end
end
