class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/92/38/c30af69c031979b08522d6f919d495b192585354c6ae8da3251403d31bca/ntf_ai-0.11.0.tar.gz"
  sha256 "e15537890280edbd0bcd9704511391fa1d75665e706db7fc8ba137064a664625"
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
