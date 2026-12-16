class Krca < Formula
  include Language::Python::Virtualenv

  desc "Audit CPU, memory, requests and limits of Kubernetes containers"
  homepage "https://github.com/upszot/kubectl-resource-container-audit"
  url "https://files.pythonhosted.org/packages/ef/e8/81eadc738e5a6796c0a16b6fe9186fb56f9ba978cc2c23004b7cff57706f/krca-6.1.10.tar.gz"
  sha256 "4e362f5f5be0cf1b0c65948f3f11bdefa7d77e80351d9e9ba6708923d529012c"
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
