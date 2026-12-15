class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/69/64/5501ab73bcf60ea7ecc2a3dd4602d62661baf691b92ee4d0168c333417dd/ntf_ai-0.9.0.tar.gz"
  sha256 "0a91d5e51ffe013c1d71715748acae97b1f89f95e25a951490e2e22570269fe8"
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
