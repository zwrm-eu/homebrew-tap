class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.2/zwrm-darwin-arm64"
      sha256 "ebae07eb78f9ce447e6b4a6660a8d79f6d55d0dcb0e84c4a18b117935b3950c5"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.2/zwrm-darwin-amd64"
      sha256 "111b34a6a964076656f981fab9af957edeb95e9aeec9158bcd9b28dc02fa1ffb"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.2/zwrm-linux-arm64"
      sha256 "b6dc342c19aa4337c1f53e1027e22512d16b734c06bdb28ba79c6a12360041ef"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.2/zwrm-linux-amd64"
      sha256 "8adad6986e8455a909811f6caa288c428c49e22a5ed8a339115ff2972ff055bc"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
