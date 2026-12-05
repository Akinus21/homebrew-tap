class Slag < Formula
  desc "Command-line clipboard utility with OSC52 support"
  homepage "https://github.com/Akinus21/slag"
  version "0.1.39"
  url "https://github.com/Akinus21/slag/releases/download/v0.1.39/slag"
  sha256 "00195f67c5487ea2a6d2873ebc41b616c26ff5a8b68a6196faf57b552c26fc4b"
  license "MIT"

  def install
    bin.install "slag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slag --version")
  end
end
