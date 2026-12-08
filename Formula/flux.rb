class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.16"

  on_intel do
    url "https://github.com/Akinus21/flux/releases/download/v0.1.16/flux-linux-x86_64.tar.gz"
    sha256 "5af838ef387490033998a3c894f5178c672960c3c6ee890d64d5a9d6ae4d6d73"
  end

  on_arm do
    url "https://github.com/Akinus21/flux/releases/download/v0.1.16/flux-linux-aarch64.tar.gz"
    sha256 "008d901e3656faf46ed1ccfd5d6f0dacca433ffff05dda652587af086490ca3a"
  end

  def install
    bin.install "flux", "flux-tray"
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
    assert_predicate bin/"flux-tray", :executable?
    assert_predicate libexec/"tailscale", :executable?
    assert_predicate libexec/"tailscaled", :executable?
  end
end
