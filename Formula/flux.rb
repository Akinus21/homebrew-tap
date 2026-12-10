class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.17"

  on_intel do
    url "https://github.com/Akinus21/flux/releases/download/v0.1.17/flux-linux-x86_64.tar.gz"
    sha256 "770897e5a3e19ac6f735216157e67a428b44d7e70d90b088070b54cb658b5e7a"
  end

  on_arm do
    url "https://github.com/Akinus21/flux/releases/download/v0.1.17/flux-linux-aarch64.tar.gz"
    sha256 "d35dc736a88a391df434dcf9e7eea78f18b121cd4b2136309611a5263afff01b"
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
