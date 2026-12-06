class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.11"
  url "https://github.com/Akinus21/flux/releases/download/v0.1.11/flux-linux-x86_64.tar.gz"
  sha256 "0ffde45cc6f5750016fb3ff939b6a8de7ab0f39aa89e3c091e589844ed67274b"

  def install
    bin.install "flux"
    # Bundled Tailscale: Flux sets it up on first run when the
    # machine has no Tailscale of its own.
    libexec.install "tailscale", "tailscaled"
  end

  service do
    run [opt_bin/"flux"]
    keep_alive true
    # Standalone default: bind this machine's own Tailscale address,
    # resolved at startup. Tailscale is bundled — on first run Flux
    # installs its daemon and starts the login flow. See the README
    # quickstart.
    environment_variables FLUX_BIND: "tailscale"
    log_path var/"log/flux.log"
    error_log_path var/"log/flux.log"
  end

  test do
    assert_predicate bin/"flux", :executable?
    assert_predicate libexec/"tailscale", :executable?
    assert_predicate libexec/"tailscaled", :executable?
  end
end
