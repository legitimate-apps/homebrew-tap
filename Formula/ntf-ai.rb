class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/72/18/e12b18198c83de01e4538bfcceed1aa607b93f8f23d2caa187a8a81c98d0/ntf_ai-0.7.2.tar.gz"
  sha256 "5361ab82e645004e948c92bd0c59df989a255363f71a8c7c9c3b429bc1fcec84"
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
