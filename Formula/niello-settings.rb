class NielloSettings < Formula
  desc "Change Niello-specific settings (authentication method) from the command line"
  homepage "https://github.com/Akinus21/niello-settings"
  version "0.1.1"
  url "https://github.com/Akinus21/niello-settings/releases/download/v0.1.1/niello-settings"
  sha256 "83f17c24172472beb0ad54b95a78eda2c9db5daa6c6b998d7e000f75fd1d4485"
  license "MIT"

  def install
    bin.install "niello-settings"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/niello-settings --version")
  end
end
