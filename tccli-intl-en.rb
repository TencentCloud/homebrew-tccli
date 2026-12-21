# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class TccliIntlEn < Formula
  include Language::Python::Virtualenv
  desc "Tencent Cloud API 3.0 Command Line Interface"
  homepage "https://www.tencentcloud.com/document/product/1013/33464?lang=en"
  url "https://github.com/TencentCloud/tencentcloud-cli-intl-en/archive/3.1.224.1.tar.gz"
  sha256 "901c38c8a452fbab9b0791294d65afb134c528cb0c25d330b19cf553e1f86ae5"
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
