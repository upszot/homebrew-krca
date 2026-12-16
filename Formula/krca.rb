class Krca < Formula
  include Language::Python::Virtualenv

  desc "Audit CPU, memory, requests and limits of Kubernetes containers"
  homepage "https://github.com/upszot/kubectl-resource-container-audit"
  url "https://files.pythonhosted.org/packages/77/4d/8a704b611c1e46cf6937db85706541407da195b1d426bafed99e309ee749/krca-6.2.0.tar.gz"
  sha256 "125edc2cbf014f2835a3f50d71ef9d7fc276329bb699ba3aa29ecc1a7936a561"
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
