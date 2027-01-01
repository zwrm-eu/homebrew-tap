class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.11/zwrm-darwin-arm64"
      sha256 "ad6c9902ac6cd36f347e0777b05676ca6e24fe18f5c8a36508edc3bd18783add"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.11/zwrm-darwin-amd64"
      sha256 "9d5342c11309881db7ab02c8ece00bfc8752e0557189c9e00e7b7e4f9d28c6ef"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.11/zwrm-linux-arm64"
      sha256 "202d1f6ae2bbfa0eae4542880a4a6b34f092e5fbe5904c1845b8d96bd09881dd"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.11/zwrm-linux-amd64"
      sha256 "c46ba8ff8bc56cfc43520b62ed7dc32fbf8b72131cc32afbdc152266f2360455"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
