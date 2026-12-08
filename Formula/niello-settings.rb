class NielloSettings < Formula
  desc "Change Niello-specific settings (authentication method) from the command line"
  homepage "https://github.com/Akinus21/niello-settings"
  version "0.1.2"
  url "https://github.com/Akinus21/niello-settings/releases/download/v0.1.2/niello-settings"
  sha256 "0d9cc0c27fd5cced0c716316245c29596a3f6e4cb0fb6c0fa614d17d829336ae"
  license "MIT"

  def install
    bin.install "niello-settings"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/niello-settings --version")
  end
end
