class Brb < Formula
  desc "Cloud Bridge CLI -- Unix-native access to cloud APIs"
  homepage "https://github.com/gustaveiffel/brb"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gustaveiffel/brb/releases/download/v0.12.0/brb-macos-arm64.tar.gz"
      sha256 "e7b970ed2340f74e3552132b9cb46fcaf3fede499993f84da835a1fddf279d89"
    else
      url "https://github.com/gustaveiffel/brb/releases/download/v0.12.0/brb-macos-x86_64.tar.gz"
      sha256 "860515f76c25e57db23c7a0842e053f0c08820c46293921668f695491f3883b0"
    end
  end

  on_linux do
    url "https://github.com/gustaveiffel/brb/releases/download/v0.12.0/brb-linux-x86_64.tar.gz"
    sha256 "99d2b692dcd490198096f8bd57e41ce1b56d2f5baee155192ea69508652559e3"
  end

  def install
    bin.install "brb"
    bin.install "brb-apple-helper" if File.exist?("brb-apple-helper")
  end

  test do
    assert_match "brb #{version}", shell_output("#{bin}/brb --version")
  end
end
