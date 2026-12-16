class Krca < Formula
  include Language::Python::Virtualenv

  desc "Audit CPU, memory, requests and limits of Kubernetes containers"
  homepage "https://github.com/upszot/kubectl-resource-container-audit"
  url "https://files.pythonhosted.org/packages/84/3c/d11b1bbd04f0d6ff7440e2ccb0a99c5ee22d2f4035bd61d6425734e99336/krca-6.2.1.tar.gz"
  sha256 "0de38f98e080a748454a12f4890d0b2f7e91c6bbf473fb5cbff0e94063637b90"
  license "GPL-3.0-or-later"

  depends_on "python@3.12"

  resource "tabulate" do
    url "https://files.pythonhosted.org/packages/46/58/8c37dea7bbf769b20d58e7ace7e5edfe65b849442b00ffcdd56be88697c6/tabulate-0.10.0.tar.gz"
    sha256 "e2cfde8f79420f6deeffdeda9aaec3b6bc5abce947655d17ac662b126e48a60d"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/krca --version")
    assert_match "v#{version}", shell_output("#{bin}/kubectl-krca --version")
  end
end
