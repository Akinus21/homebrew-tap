class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://github.com/Akinus21/corten"
  url "https://github.com/Akinus21/corten/releases/download/v0.0.239/corten-v0.0.239"
  version "0.0.239"
  sha256 "4732d8b80466f9c9e1d3be9f4ef7d4275f12ffda7333b952d11a00c2ccc87e20"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/corten/releases/download/v0.0.239"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d9bc0104d8cffa3dfbf0fc59ea92843f72b758c24e0ed3b3ca01e15c0e8711ab"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
