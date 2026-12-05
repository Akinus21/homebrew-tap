class Flux < Formula
  desc "MCP server for AI administration of a Niello OS desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.1"
  url "https://github.com/Akinus21/flux/releases/download/v0.1.1/flux"
  sha256 "2b70058b1aaeda0f6ef0456d231f75caf22f647fce7452bab1df7bb23a6550fe"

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
