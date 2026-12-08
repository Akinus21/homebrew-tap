class NielloSettings < Formula
  desc "Change Niello-specific settings (authentication method) from the command line"
  homepage "https://github.com/Akinus21/niello-settings"
  version "0.2.0"
  url "https://github.com/Akinus21/niello-settings/releases/download/v0.2.0/niello-settings-v0.2.0.tar.gz"
  sha256 "489e21fd8f32d99de3efe6e9a8e03bbeb26c5959c36cb815d763b958f75d6d3f"
  license "MIT"

  def install
    bin.install "niello-settings"
    bin.install "niello-greeter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/niello-settings --version")
  end
end
