class PlyAgent < Formula
  desc "Ply worker: probes this machine, registers with Ply Orchestrate, and runs its one assigned layer slice"
  homepage "https://github.com/Akinus21/ply-agent"
  version "0.1.1"

  on_intel do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.1.1/ply-agent-linux-x86_64.tar.gz"
    sha256 "1dadf44e44bb23c0fe5ad59f8e0dd3b27362fee60aeec7077a1965839f3411b5"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.1.1/ply-agent-linux-aarch64.tar.gz"
    sha256 "e01acdef74b2c32d1edc7de136bf2cad510f2137676be7acbdc0173a9d8f8471"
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
