class PlyAgent < Formula
  desc "Ply worker: probes this machine, registers with Ply Orchestrate, and runs its one assigned layer slice"
  homepage "https://github.com/Akinus21/ply-agent"
  version "0.4.1"

  on_intel do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.4.1/ply-agent-linux-x86_64.tar.gz"
    sha256 "19c9f111b664de4215db56f10d5723d69edca81bb9d10b9cfcb1855bbd0be668"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.4.1/ply-agent-linux-aarch64.tar.gz"
    sha256 "3608cceca908430a8bdb7afdb42b3027ee4f33489fb5a78ea166f67b4003b4f4"
  end

  def install
    bin.install "ply-agent", "ply-stage", "ply-slice"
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
