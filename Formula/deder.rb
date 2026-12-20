# Generated with JReleaser 1.27.0 at 2026-12-20T16:54:08.050761552Z

class Deder < Formula
  desc "Deder Build Tool"
  homepage "https://github.com/sake92/deder"
  version "0.25.0"
  license "Apache-2"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sake92/deder/releases/download/v0.25.0/deder-client-linux-x86_64", :using => :nounzip
    sha256 "c9caa90225aa4691b2aae11faaad6c24d2adbe6c7d8c1229a8069b09ad6645a3"

    def install
      bin.install "deder-client-linux-x86_64" => "deder"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sake92/deder/releases/download/v0.25.0/deder-client-osx-aarch_64", :using => :nounzip
    sha256 "0618ee42dcb46b109f2164098ca8066b1d40f0a3310320c0deac1ed1e71177ba"

    def install
      bin.install "deder-client-osx-aarch_64" => "deder"
    end
  end


  test do
    output = shell_output("#{bin}/deder --version")
    assert_match "0.25.0", output
  end
end
