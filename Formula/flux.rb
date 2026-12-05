class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.4"
  url "https://github.com/Akinus21/flux/releases/download/v0.1.4/flux"
  sha256 "fb1ca3b8788bf4ffca06fe68533ff1c36117bed27e3bfbdc09c0d3f0b42469ea"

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
