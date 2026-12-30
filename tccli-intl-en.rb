# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class TccliIntlEn < Formula
  include Language::Python::Virtualenv
  desc "Tencent Cloud API 3.0 Command Line Interface"
  homepage "https://www.tencentcloud.com/document/product/1013/33464?lang=en"
  url "https://github.com/TencentCloud/tencentcloud-cli-intl-en/archive/3.1.228.1.tar.gz"
  sha256 "59b5488b129a63de0b9412efe83d059f0b53e54866462a3dd3eae1b9053d4bd3"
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
