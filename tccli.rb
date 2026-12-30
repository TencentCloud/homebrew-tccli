# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class Tccli < Formula
  include Language::Python::Virtualenv
  desc "Tencent Cloud API 3.0 Command Line Interface"
  homepage "https://cloud.tencent.com/document/product/440/6176"
  url "https://github.com/TencentCloud/tencentcloud-cli/archive/3.1.232.1.tar.gz"
  sha256 "ea0bc47d2c87825c6490d0366938486899c9c0497952ecf584efdc5ea56359d6"
  license "Apache-2.0"

  depends_on "python@3.14"

  def install
    python = "python3.14"
    virtualenv_create(libexec, python)
    pip = [python, "-m", "pip", "--python=#{libexec}/bin/python"]
    system(*pip, "install", "-v", "--ignore-installed", buildpath)
    bin.install_symlink libexec/"bin/tccli", libexec/"bin/tccli_completer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tccli --version")
  end
end
