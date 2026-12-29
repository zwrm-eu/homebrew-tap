class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.19/zwrm-darwin-arm64"
      sha256 "03b44f1f07cccb64b1cd53d40f052dd605ed4b556d7c3492c214d33e6410345c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.19/zwrm-darwin-amd64"
      sha256 "3fe11de9d52da569d15d2d7d2fae3572d104824594443c67781cb6a10fb2e9a1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.19/zwrm-linux-arm64"
      sha256 "fe03431cc872fb6f14bebdf067870b57853f6711c48e4d313c40141ff5c96e7b"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.19/zwrm-linux-amd64"
      sha256 "9cacfb7f42da585b3c7ee279dbb5620694b2f93d8609ebc96ca67e8f0a9b648c"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
