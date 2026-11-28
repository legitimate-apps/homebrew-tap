class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/e8/6d/2a3debbe021ed0f6fa25cdb4f9d9dc7efbc85cdd0c3555aaac8e8c9d95f7/ntf_ai-0.5.1.tar.gz"
  sha256 "1ca9eeb4dc1d06fb1f69cfd09e4e6bd6dec727b67478e65b221140edd6e9983a"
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
