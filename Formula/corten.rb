class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://github.com/Akinus21/corten"
  url "https://github.com/Akinus21/corten/releases/download/v0.0.236/corten-v0.0.236"
  version "0.0.236"
  sha256 "e523cf77c0bde24b6d39d7a23d85a1565e40ed0a3c1d3bfb064b8036d837b456"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/corten/releases/download/v0.0.236"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3dbed004e62494a9e22b556672adf77acb9bae813fca1caf3a196c21dfe1fb3c"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
