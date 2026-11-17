# Generated with JReleaser 1.27.0 at 2026-11-17T21:05:56.938109948Z

class Deder < Formula
  desc "Deder Build Tool"
  homepage "https://github.com/sake92/deder"
  version "0.23.0"
  license "Apache-2"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sake92/deder/releases/download/v0.23.0/deder-client-linux-x86_64", :using => :nounzip
    sha256 "57c2cb61a319b27c4b97d9c821422939527cf6e872a502ddc0b1d8c2b0e9defa"

    def install
      bin.install "deder-client-linux-x86_64" => "deder"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sake92/deder/releases/download/v0.23.0/deder-client-osx-aarch_64", :using => :nounzip
    sha256 "2cf1acb344010beb4d145979d5d790d5967c38a8a87db066f2b2559322ccd747"

    def install
      bin.install "deder-client-osx-aarch_64" => "deder"
    end
  end


  test do
    output = shell_output("#{bin}/deder --version")
    assert_match "0.23.0", output
  end
end
