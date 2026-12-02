class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/98/d4/6e9b93395188d2a7221b0f12cdc1533d6419b95134dbfc76de381bbfea77/ntf_ai-0.6.1.tar.gz"
  sha256 "6bffff9c8ba0f51256e192025bf375e50aa6a1bab1f3264d25b68b5510ba1b35"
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
