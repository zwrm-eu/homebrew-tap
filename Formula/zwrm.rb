class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.33/zwrm-darwin-arm64"
      sha256 "fbfe39a1c0a37c56a61751c34eb9e68d3123fef9eb2b0cac2efe088e5cd46aef"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.33/zwrm-darwin-amd64"
      sha256 "10eb2c04ea338f3546e784456b057a61d4404d070012f9a0ad5d4cba9aa4095b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.33/zwrm-linux-arm64"
      sha256 "fea0255cea97d081dabfef15d6005a32f0a0eb490a7e46927e6200feeb7676a7"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.33/zwrm-linux-amd64"
      sha256 "d69adcd98cc7a226a32f79b1457506ab93f457a2bd3fa593bbf2fe7e06261d16"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
