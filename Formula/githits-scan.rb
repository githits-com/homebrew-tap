class GithitsScan < Formula
  desc "Generate SBOMs, audit dependencies, and check licenses"
  homepage "https://github.com/githits-com/githits-scan"
  url "https://github.com/githits-com/githits-scan/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "cba5fa5184cd71318464fa5c3e72053feed0a07e6c3e38a0e30d526cb5240b9b"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/githits-com/homebrew-tap/releases/download/githits-scan-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "35b041562d86c1c67a62b0f12156cd93293c982a13be9855a01833acf615ae4b"
    sha256 cellar: :any,                 arm64_linux:   "4091e3003b19abaa8e6c75ed5cd8bd58012f58f6c5d222fb8feafad42285bf92"
    sha256 cellar: :any,                 x86_64_linux:  "8c185bdb4b1b23bb88fb9d8d55bc52445c2225fc5d420a306ebd67f249d622ab"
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
