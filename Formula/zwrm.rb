class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.13/zwrm-darwin-arm64"
      sha256 "3cce389246e86a7a0eae77f2ad259ef57994c72d3a626e039bc9a78a313864a0"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.13/zwrm-darwin-amd64"
      sha256 "6e05eb7dbe09953ad5872a60242bdcb7a6d354e4e9b3d6d8a78a8b5884388ea6"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.13/zwrm-linux-arm64"
      sha256 "7b333995ae608106b1dc0fefc26fc492d9b9a864967b901accf29187fe8a2c0a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.13/zwrm-linux-amd64"
      sha256 "4035b67b6188d29396b1adabc3dbcf9b6b6739b617f9492d2edd233a8eaaf908"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
