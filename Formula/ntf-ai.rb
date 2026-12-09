class NtfAi < Formula
  include Language::Python::Virtualenv

  desc "Phone notifications and replies for AI agents, over the ntfy protocol"
  homepage "https://ntf-ai.app"
  url "https://files.pythonhosted.org/packages/13/f1/f4516cd3e4d6cfef91cbd5c55fcce6dddb9f831280ae012f9ed49df432e8/ntf_ai-0.7.3.tar.gz"
  sha256 "9ba7e297aaca27f8df99b899c201bd49b5f087f278718effb46568e58dc6bad4"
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
