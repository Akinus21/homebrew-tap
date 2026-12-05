class Flux < Formula
  desc "MCP server for AI administration of a Niello OS desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.3"
  url "https://github.com/Akinus21/flux/releases/download/v0.1.3/flux"
  sha256 "079a19869d2c42dd76e8cff1770f1d78608e893d102d6841a46788fa5f400ad3"

  def install
    bin.install "flux"
  end

  service do
    run [opt_bin/"flux"]
    keep_alive true
    log_path var/"log/flux.log"
    error_log_path var/"log/flux.log"
  end

  test do
    assert_predicate bin/"flux", :executable?
  end
end
