# Generated with JReleaser 1.27.0 at 2026-12-25T11:41:38.178836149Z

class Deder < Formula
  desc "Deder Build Tool"
  homepage "https://github.com/sake92/deder"
  version "0.27.0"
  license "Apache-2"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sake92/deder/releases/download/v0.27.0/deder-client-linux-x86_64", :using => :nounzip
    sha256 "a9a0b4b80eedbbb30fd21762562e1ca9b2bd69a65c5179e7240b9a2b94739f0b"

    def install
      bin.install "deder-client-linux-x86_64" => "deder"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sake92/deder/releases/download/v0.27.0/deder-client-osx-aarch_64", :using => :nounzip
    sha256 "76dd254d8c663543b7b72e5f51ff900259e5b9b587710846315fd82717615d94"

    def install
      bin.install "deder-client-osx-aarch_64" => "deder"
    end
  end


  test do
    output = shell_output("#{bin}/deder --version")
    assert_match "0.27.0", output
  end
end
