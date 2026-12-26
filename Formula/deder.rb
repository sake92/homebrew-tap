# Generated with JReleaser 1.27.0 at 2026-12-26T08:19:24.518299329Z

class Deder < Formula
  desc "Deder Build Tool"
  homepage "https://github.com/sake92/deder"
  version "0.28.0"
  license "Apache-2"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sake92/deder/releases/download/v0.28.0/deder-client-linux-x86_64", :using => :nounzip
    sha256 "50d1f581a2269309b9fc4ee730cf61bb9e47293af80596e30eb70b94591e91be"

    def install
      bin.install "deder-client-linux-x86_64" => "deder"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sake92/deder/releases/download/v0.28.0/deder-client-osx-aarch_64", :using => :nounzip
    sha256 "4f6cf08a7c33f9d2277f0bd5dc3ed2807d5b0a0ab877adb03f928695d1a64e63"

    def install
      bin.install "deder-client-osx-aarch_64" => "deder"
    end
  end


  test do
    output = shell_output("#{bin}/deder --version")
    assert_match "0.28.0", output
  end
end
