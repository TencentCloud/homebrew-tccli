# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class TccliIntlEn < Formula
  include Language::Python::Virtualenv
  desc "Tencent Cloud API 3.0 Command Line Interface"
  homepage "https://www.tencentcloud.com/document/product/1013/33464?lang=en"
  url "https://github.com/TencentCloud/tencentcloud-cli-intl-en/archive/3.1.223.1.tar.gz"
  sha256 "690b498e8bce73bf7cfa42b77f366e4cb8ad2514541175aeeeb77708d23323fd"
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
