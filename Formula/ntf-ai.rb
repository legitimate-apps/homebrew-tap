class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/e7/58/1541f490152e5f22ed335cd3f7ca8aa46fb65d38f570a16c6f6c0cd9bffe/ntf_ai-0.7.1.tar.gz"
  sha256 "bc0c6445a31bca13d13920aa50e9724bb2a6948b777e70b82f5fffe234e3dac4"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "ntf-ai #{version}", shell_output("#{bin}/ntf --version")
    assert_match "ntf-ai #{version}", shell_output("#{bin}/ntf-ai --version")
    assert_match "phone notifications", shell_output("#{bin}/ntf --help")
  end
end
