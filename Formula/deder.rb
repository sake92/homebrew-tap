# Generated with JReleaser 1.27.0 at 2026-12-04T17:43:40.157142403Z

class Deder < Formula
  desc "Deder Build Tool"
  homepage "https://github.com/sake92/deder"
  version "0.24.0"
  license "Apache-2"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sake92/deder/releases/download/v0.24.0/deder-client-linux-x86_64", :using => :nounzip
    sha256 "064488cabec40d6e3b2892006e7a15a4939b9cc988aeecdcd48db14bc5e4cc91"

    def install
      bin.install "deder-client-linux-x86_64" => "deder"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sake92/deder/releases/download/v0.24.0/deder-client-osx-aarch_64", :using => :nounzip
    sha256 "ee0138a61f834983a7cc7ade28f5dd7fbf1df368c7cdd0959fb4bd56ebb32f45"

    def install
      bin.install "deder-client-osx-aarch_64" => "deder"
    end
  end


  test do
    output = shell_output("#{bin}/deder --version")
    assert_match "0.24.0", output
  end
end
