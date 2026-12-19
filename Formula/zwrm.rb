class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.6/zwrm-darwin-arm64"
      sha256 "34afff6c1f504ec8b18e39b738ff57544d6597d1e41e6860e713a924fe194e3e"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.6/zwrm-darwin-amd64"
      sha256 "27f8afafd633386c9dbbf3d2c0047cba0d26471ca664d3a07dfaba9a16905890"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.6/zwrm-linux-arm64"
      sha256 "d24688bdca613c1127ad08315a75635a6a57e7f3aa9737725245199ed8a5b0c1"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.6/zwrm-linux-amd64"
      sha256 "d786e8f472afa1876a1d84bb659a3b10b48b0257d3e9e0932ddb7bab0c4be3af"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
