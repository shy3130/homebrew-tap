class Devreaper < Formula
  desc "Local runtime and disk guard for AI coding agents"
  homepage "https://github.com/shy3130/devreaper"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shy3130/devreaper/releases/download/v0.3.0/devreaper-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "e48483813ab3cc2a88410156249f8365f451dc88c9afc5f8abddf249af1d6118"
    else
      url "https://github.com/shy3130/devreaper/releases/download/v0.3.0/devreaper-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "9cbc69349b48efa3a249f07900b1ceef92e92c1bc8c0103e4683fe6abef62cd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shy3130/devreaper/releases/download/v0.3.0/devreaper-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "751340638c88e37b5f5d345b69aeecf819ea65135c32a8927b3f9ababe866afc"
    else
      url "https://github.com/shy3130/devreaper/releases/download/v0.3.0/devreaper-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "208e2a44ca0e856fd7d534848df13e0161e03413320e968f35aa880b766b17ca"
    end
  end

  def install
    bin.install "devreaper"
    %w[README.md README.zh-CN.md LICENSE COMMERCIAL.md SOURCE.txt].each do |file|
      doc.install file if File.exist?(file)
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devreaper --version")
    assert_match "devreaper", shell_output("#{bin}/devreaper skill print")
  end
end
