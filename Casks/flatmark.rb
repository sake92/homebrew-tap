# Generated with JReleaser 1.27.0 at 2026-12-03T09:24:20.584574513Z


cask "flatmark" do
  desc "Static site generator"
  homepage "https://sake92.github.io/flatmark/"
  url "https://github.com/sake92/flatmark/releases/download/v0.4.0/flatmark-1.0.0.pkg",
      verified: "github.com"
  version "0.4.0"
  sha256 "ff0ea1c4ea4a36914af9456f8671604a1dcada9cac7c325796b7e4443c414507"
  name "Flatmark"


  pkg "flatmark-1.0.0.pkg"
  uninstall pkgutil: "ba.sake.flatmark",
            delete: "/usr/local/bin/flatmark"
end
