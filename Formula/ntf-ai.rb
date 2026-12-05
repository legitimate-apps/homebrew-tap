class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/d5/3a/6e38a1d9e78a856b1b5ab312b3cde6aa1aedf964606c57e393c1b6bb5ff5/ntf_ai-0.7.0.tar.gz"
  sha256 "2956ea52c4b523059ff39bf3a1adf6cb542d80a35e887e207170ad9070beec16"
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
