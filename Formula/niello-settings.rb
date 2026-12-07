class NielloSettings < Formula
  desc "Change Niello-specific settings (authentication method) from the command line"
  homepage "https://github.com/Akinus21/niello-settings"
  version "0.0.0"
  url "https://github.com/Akinus21/niello-settings/releases/download/v0.0.0/niello-settings"
  sha256 "f2b067e66a6a9a20f19381c3e8594077874e6c9ccd0bc5d7752a8a7ae0687527"
  license "MIT"

  def install
    bin.install "niello-settings"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/niello-settings --version")
  end
end
