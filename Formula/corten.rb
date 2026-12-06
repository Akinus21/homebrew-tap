class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://github.com/Akinus21/corten"
  url "https://github.com/Akinus21/corten/releases/download/v0.0.238/corten-v0.0.238"
  version "0.0.238"
  sha256 "efea666c3a9001f160fd17e5c566fb7ab85c4f1b11c3f4a85b7cc597affec967"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/corten/releases/download/v0.0.238"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4087f21ea3685d8609b0acd0414cf9fb65b1a0a1a939e5af0725ca529bfb5ccd"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
