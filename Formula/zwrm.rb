class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.3/zwrm-darwin-arm64"
      sha256 "8c062c1569b454d8731c94e7a258c2f7f2dd503d2d6733cfc6a351abc9806daa"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.3/zwrm-darwin-amd64"
      sha256 "1c27810a8589393dac497ee94919a9b490e5fc3aa5edc310918d5fee79264011"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.3/zwrm-linux-arm64"
      sha256 "05ae6b6e571b95b9f3ca96db0ca49a29eebb2bdcd4c2cdd2ea12b617e7476337"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.3/zwrm-linux-amd64"
      sha256 "47033eecd3a4a76ffbbe997bb200d8ae4351980953e261a3adb0e99d94c31c13"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
