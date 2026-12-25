class FleetRemote < Formula
  desc "Read and answer this Mac's coding agents from an iPhone or iPad"
  homepage "https://legitimateapps.com/fleet-remote"
  url "https://github.com/legitimate-apps/fleet-remote/releases/download/v1.0.0/fleet-remote-1.0.0-macos-arm64.tar.gz"
  version "1.0.0"
  sha256 "145418fcac2ad3f5721d37e452c93a67d49159e3ab461264a45b5511662d99ff"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"fleet-remote"
  end

  def caveats
    <<~EOS
      To finish, run:
        fleet-remote setup

      Before "brew uninstall fleet-remote", run "fleet-remote uninstall". It stops
      the server and takes the plugin out of Claude Code, if you use that.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fleet-remote version")
  end
end
