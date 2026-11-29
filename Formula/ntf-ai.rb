class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/d9/db/98384b068c6eca6d800018236ce7441f9812961a36eec2b252eebe079dfc/ntf_ai-0.6.0.tar.gz"
  sha256 "01ee6d86756851eb5875a0bc63e5f096d6404797a8ae8f44bb537dae2b514527"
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
