class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://github.com/Akinus21/corten"
  url "https://github.com/Akinus21/corten/releases/download/v0.0.237/corten-v0.0.237"
  version "0.0.237"
  sha256 "df3ab07c3034edd233763f2c9cc2c59112d872241ff2ed5b171002472a1948f0"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/corten/releases/download/v0.0.237"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cfa4cec25c1588fb52b66b5e5764840ea72d1a6db75403818284a575b42e7462"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
