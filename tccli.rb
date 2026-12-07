# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class Tccli < Formula
  include Language::Python::Virtualenv
  desc "Tencent Cloud API 3.0 Command Line Interface"
  homepage "https://cloud.tencent.com/document/product/440/6176"
  url "https://github.com/TencentCloud/tencentcloud-cli/archive/3.1.216.1.tar.gz"
  sha256 "814d38c025de3f21b10ca36438128695a85131b22856ba5963bccc1626aa9b04"
  license "Apache-2.0"

  depends_on "python@3.14"

  def install
    virtualenv_create(libexec, "python3")
    system "python3", "-m", "pip", "--python=#{libexec}/bin/python",
                                   "install", "-v", "--ignore-installed", buildpath
    bin.install_symlink libexec/"bin/tccli", libexec/"bin/tccli_completer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tccli --version")
  end
end
