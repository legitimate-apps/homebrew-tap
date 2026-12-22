class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/a3/d0/52d8f788fb17894993f1b5626fccb6f79d3e33866f711410a67e8205648a/ntf_ai-0.10.0.tar.gz"
  sha256 "153077ef4051612e5c463663fd0aa8b9f8f06aaab04bec6ad25299864bea79c8"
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
