class Flux < Formula
  desc "MCP server that lets an AI assistant administer your desktop"
  homepage "https://github.com/Akinus21/flux"
  version "0.1.15"

  on_intel do
    url "https://github.com/Akinus21/flux/releases/download/v0.1.15/flux-linux-x86_64.tar.gz"
    sha256 "303f0296d05b790f5f9f762011fdaac033dabb6614d54770926f2bb9f707e9dc"
  end

  on_arm do
    url "https://github.com/Akinus21/flux/releases/download/v0.1.15/flux-linux-aarch64.tar.gz"
    sha256 "36e48d5c49f3e1b5dccbc6e683ff42cbec6c98a8a10d86133450c78b36319815"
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
