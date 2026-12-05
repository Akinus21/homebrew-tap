class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.5"
  url "https://github.com/Akinus21/flux/releases/download/v0.1.5/flux"
  sha256 "70c5bb00f963beb851ad5cf96b1454b705e888a22166316d40eb2182c3897180"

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
