class PlyAgent < Formula
  desc "Ply worker: probes this machine, registers with Ply Orchestrate, and runs its one assigned layer slice"
  homepage "https://github.com/Akinus21/ply-agent"
  version "0.1.0"

  on_intel do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.1.0/ply-agent-linux-x86_64.tar.gz"
    sha256 "b32317c708b5f59e3d1db5a232712b68ee3737a25694cb9c3d5c9bcf04065963"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.1.0/ply-agent-linux-aarch64.tar.gz"
    sha256 "19e7baace2e682946e348e719c4e159278412bb2ea2f5be785e6f60a302a8704"
  end

  def install
    bin.install "ply-agent"
  end

  service do
    run [opt_bin/"ply-agent"]
    keep_alive true
    log_path var/"log/ply-agent.log"
    error_log_path var/"log/ply-agent.log"
  end

  test do
    assert_predicate bin/"ply-agent", :executable?
    assert_match "ply-agent", shell_output("#{bin}/ply-agent --version")
  end
end
