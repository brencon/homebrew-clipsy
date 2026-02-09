class Clipsy < Formula
  include Language::Python::Virtualenv

  desc "Lightweight clipboard history manager for macOS"
  homepage "https://github.com/brencon/clipsy"
  url "https://files.pythonhosted.org/packages/7e/bd/47793b8b8e9d568a7168127de26e1beef415b0a4a3dcdee5fcb0a49265e1/clipsy-1.10.0.tar.gz"
  sha256 "baa592cddedb6fdbccaed373680ee5c072ec4dec32486a9ba3182b94cd32e1c3"
  license "MIT"

  depends_on "python@3.13"
  depends_on :macos

  resource "pyobjc-core" do
    url "https://files.pythonhosted.org/packages/b8/b6/d5612eb40be4fd5ef88c259339e6313f46ba67577a95d86c3470b951fce0/pyobjc_core-12.1.tar.gz"
    sha256 "2bb3903f5387f72422145e1466b3ac3f7f0ef2e9960afa9bcd8961c5cbf8bd21"
  end

  resource "pyobjc-framework-Cocoa" do
    url "https://files.pythonhosted.org/packages/02/a3/16ca9a15e77c061a9250afbae2eae26f2e1579eb8ca9462ae2d2c71e1169/pyobjc_framework_cocoa-12.1.tar.gz"
    sha256 "5556c87db95711b985d5efdaaf01c917ddd41d148b1e52a0c66b1a2e2c5c1640"
  end

  resource "rumps" do
    url "https://files.pythonhosted.org/packages/b2/e2/2e6a47951290bd1a2831dcc50aec4b25d104c0cf00e8b7868cbd29cf3bfe/rumps-0.4.0.tar.gz"
    sha256 "17fb33c21b54b1e25db0d71d1d793dc19dc3c0b7d8c79dc6d833d0cffc8b1596"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      To start clipsy and install as a background service:
        clipsy

      To check status:
        clipsy status

      To stop and remove from login items:
        clipsy uninstall
    EOS
  end

  test do
    assert_match "clipsy", shell_output("#{bin}/clipsy --help 2>&1", 0).downcase
  end
end
