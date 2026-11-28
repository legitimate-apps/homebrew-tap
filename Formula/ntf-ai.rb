class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/8d/d3/abbe2378c7a90246cebf369895153401a5b4e3ac008309e72551e2969d7a/ntf_ai-0.5.0.tar.gz"
  sha256 "7e1f5eda53001d55e29196d02a3cf8041e51abecd3a21fdea48f8fa4e128f53c"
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
