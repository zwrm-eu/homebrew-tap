class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.18/zwrm-darwin-arm64"
      sha256 "93423012825552d9a0fa8ae31468ce45225f86bd86613ca08f31e10884bd8800"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.18/zwrm-darwin-amd64"
      sha256 "24c75f210620fec4db68d4e42ca22c0a709e68caaf457f9068dc14efde37e14b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.18/zwrm-linux-arm64"
      sha256 "ed564e94092ebe1d6d0d7b4f3790768651cffa57e6e0c947b6a07da233473d55"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.18/zwrm-linux-amd64"
      sha256 "504e913ac52af2c3f9b665f415f3362f9bd9534b92bdb06ea76cf7e8c93a4343"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
