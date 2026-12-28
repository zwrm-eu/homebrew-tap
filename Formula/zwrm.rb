class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.17/zwrm-darwin-arm64"
      sha256 "56d9d212833e620af1e175bd19cab7a64c0c5fa810282e4e9a5234f29c32cd4e"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.17/zwrm-darwin-amd64"
      sha256 "718a91d5c6c9fc3c1650a9d39e6a295982f7c013728c5726d5067f4002356e57"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.17/zwrm-linux-arm64"
      sha256 "a3595d81268eb263a1ce5d2d01e288ee1d4d2799dc7e6555b0a10de8a976bd51"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.17/zwrm-linux-amd64"
      sha256 "cc0a83687d0bcafa1f7e495647a1b1b81ce38f8be38b4b7933b44248f70effa6"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
