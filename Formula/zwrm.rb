class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.1/zwrm-darwin-arm64"
      sha256 "a07c5a50e432b00426ab572537348d152de6e974c293e7825814c32c896d37fa"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.1/zwrm-darwin-amd64"
      sha256 "5e9e2fe49a5c1aaf89fc250600b0b9ffd5205d69b30b7868f4f9c60aa93e8da4"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.1/zwrm-linux-arm64"
      sha256 "422a97e0a4236f5a725d7c520fa05468c5faa27a7d26399a5483c0fc25b20b2a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.1/zwrm-linux-amd64"
      sha256 "f1b724192b8f652dfb775902a6d788581a40e40190e0a298f3c12585f6df64d2"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
