class Krca < Formula
  include Language::Python::Virtualenv

  desc "Audit CPU, memory, requests and limits of Kubernetes containers"
  homepage "https://github.com/upszot/kubectl-resource-container-audit"
  url "https://files.pythonhosted.org/packages/48/75/144f6e7af21220262b8707fe383e2a3f1fea8a4b8b99a77324b6bb185068/krca-6.1.9.tar.gz"
  sha256 "07b35d5629e27f6fdcdf62b90fba4fa5d3afba9cc234c1b8be7b3c9e0132d9cf"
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
