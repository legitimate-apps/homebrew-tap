class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/1a/1f/5380e519038641cedd80784a2a2957ba3e1a1cbcd8c2143f21fd7dc1c99a/ntf_ai-0.8.0.tar.gz"
  sha256 "62c3750aff90980f9073922ba2f95beb2acfe4a054e8bde05458e1a4ad8f1fc9"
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
