class GithitsScan < Formula
  desc "Generate SBOMs, audit dependencies, and check licenses"
  homepage "https://github.com/githits-com/githits-scan"
  url "https://github.com/githits-com/githits-scan/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "e2cbdb709729540a0cf380e6c78fe1861ae26bb042c5181cb6a4a0ad934d5663"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/githits-com/homebrew-tap/releases/download/githits-scan-0.8.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "736298b7be266bc532f96909993f90c123459c7781636c5659f0956798b651eb"
    sha256 cellar: :any,                 arm64_linux:   "2e1af7faa1bc264e8d919e76aeafb62b5735288065fd5ec7ac50aa061a5ecc90"
    sha256 cellar: :any,                 x86_64_linux:  "d570151bf3819c6e1f16ce995fcd3716eb7bde48387d98bf5c14cf036a65b4e5"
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
