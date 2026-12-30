class Clipsy < Formula
  include Language::Python::Virtualenv

  desc "Lightweight clipboard history manager for macOS"
  homepage "https://github.com/brencon/clipsy"
  url "https://files.pythonhosted.org/packages/29/f6/d211f0fb368f70e2005f084aa5d230b852707962993e1014c793c41d2ec7/clipsy-1.11.10.tar.gz"
  sha256 "032ba5731069cd1066b71dbdd59be8c1d78a4f957e0311af17552f842ab7c718"
  license "MIT"

  depends_on :macos
  depends_on "python@3.14"

  resource "pyobjc-core" do
    url "https://files.pythonhosted.org/packages/36/5f/b14b6b66a38f628af7a0983728f8d7360f17b68075bcd86631872aa7bb71/pyobjc_core-13.1.tar.gz"
    sha256 "fd73c9020389c325d2045992134a8d89f8f554b46084c8ff36fe05a54bc9996e"
  end

  resource "pyobjc-framework-Cocoa" do
    url "https://files.pythonhosted.org/packages/8d/f9/20f550e334092a7e762fc9a9e8214ea4750b622c08b594c20782910daa31/pyobjc_framework_cocoa-13.1.tar.gz"
    sha256 "2f373dedbfffc236ed2f6278b45ea5f053940e621a486b2e9f4d23a06b06ba22"
  end

  resource "pyobjc-framework-Quartz" do
    url "https://files.pythonhosted.org/packages/76/07/8593e98a622f08b80b0d7622d1598be25ccdb506fce1bb38f5d46a2e6aec/pyobjc_framework_quartz-13.1.tar.gz"
    sha256 "08ac31f4193e8f433cadc53d4e3681cc39021c5846de75424a317e51d20885b1"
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

      After `brew upgrade clipsy`, choose Quit from the clipsy menu;
      the login item then starts the new version.

      Auto-paste needs Accessibility permission for Homebrew's Python
      (System Settings > Privacy & Security > Accessibility). Re-grant it
      after upgrading Python; without it clipsy copies only.
    EOS
  end

  test do
    assert_match "clipsy", shell_output("#{bin}/clipsy --help 2>&1").downcase
  end
end
