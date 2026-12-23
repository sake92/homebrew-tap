# Generated with JReleaser 1.27.0 at 2026-12-23T14:04:45.327140999Z

class Deder < Formula
  desc "Deder Build Tool"
  homepage "https://github.com/sake92/deder"
  version "0.26.0"
  license "Apache-2"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sake92/deder/releases/download/v0.26.0/deder-client-linux-x86_64", :using => :nounzip
    sha256 "aaaeedb2d5586d844069e17bcb402ca5119b0d3d08ff29361f5ff27cc765cb48"

    def install
      bin.install "deder-client-linux-x86_64" => "deder"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sake92/deder/releases/download/v0.26.0/deder-client-osx-aarch_64", :using => :nounzip
    sha256 "89282c956950c2be44d2340aa0e27ca4a2bfd875592fc10d107e00590a213a14"

    def install
      bin.install "deder-client-osx-aarch_64" => "deder"
    end
  end


  test do
    output = shell_output("#{bin}/deder --version")
    assert_match "0.26.0", output
  end
end
