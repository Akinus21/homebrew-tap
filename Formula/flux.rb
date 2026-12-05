class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.6"
  url "https://github.com/Akinus21/flux/releases/download/v0.1.6/flux"
  sha256 "0a57166e870470667bac5c1502b597ec317f1c39e1a820b5db03053941d31424"

  def install
    bin.install "flux"
  end

  service do
    run [opt_bin/"flux"]
    keep_alive true
    # Standalone default: bind this machine's own Tailscale address,
    # resolved at startup. Install Tailscale and run `tailscale up`
    # before starting the service. See the README quickstart.
    environment_variables FLUX_BIND: "tailscale"
    log_path var/"log/flux.log"
    error_log_path var/"log/flux.log"
  end

  test do
    assert_predicate bin/"flux", :executable?
  end
end
