class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.2.0"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.2.0/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "9cd05354b8d825d365db08b57c0f293c9d348b0f91a10c3fffbfe5e1632e3928"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.2.0/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "9912c9e515a66afea938f111ab745a618a1479f47a09566f23ce3dcdfdcd4ad1"
  end

  def install
    bin.install "ply-orchestrate"
  end

  service do
    run [opt_bin/"ply-orchestrate"]
    keep_alive true
    log_path var/"log/ply-orchestrate.log"
    error_log_path var/"log/ply-orchestrate.log"
  end

  test do
    assert_predicate bin/"ply-orchestrate", :executable?
    assert_match "ply-orchestrate", shell_output("#{bin}/ply-orchestrate --version")
  end
end
