class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.6/zwrm-darwin-arm64"
      sha256 "74b1a450c3a7963856a9391db6b3e3db77c103569e7fe8f5a7fe5fb76a42e14a"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.6/zwrm-darwin-amd64"
      sha256 "0b6bce0ccf00d986815ca64ed14a90dbc8e4b06fdbe5372635663b80b60ebf9b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.6/zwrm-linux-arm64"
      sha256 "1a0b99ae77baf505205d6b39fb1ccb2acfa9766830229cbb4e5efed81afff3f3"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.6/zwrm-linux-amd64"
      sha256 "3c503273e6f5066a0c05a25677c77e67eff41c7d4316f58cf98b73a5b6a87831"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
