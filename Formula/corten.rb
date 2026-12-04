class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://github.com/Akinus21/corten"
  url "https://github.com/Akinus21/corten/releases/download/v0.0.235/corten-v0.0.235"
  version "0.0.235"
  sha256 "88e02cbd18e57693c64551928f10f3063cb761edcd64f043e693f81f529a6789"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/corten/releases/download/v0.0.235"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "99050b2eacc5b83d7b945f5d57d3b0e8f1f87f7e6db064604323fbb3ee71f6f2"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
