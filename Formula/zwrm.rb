class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.14/zwrm-darwin-arm64"
      sha256 "8d2f9c2b0d8549775ec5c22511125bd478a25b7fc48248c8da716cfe6754182f"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.14/zwrm-darwin-amd64"
      sha256 "aa333b67d65111119113b5237185c3d88f0ca444645ea6b07a0b00eab36f73e1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.14/zwrm-linux-arm64"
      sha256 "5b64970a00e0031506c43d9450a1409c926eda467d09a308d10bc340503a677a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.14/zwrm-linux-amd64"
      sha256 "e1c5f71f0a5004115bdca6481e536f792c0a3d64107512fb3778f6d55065c262"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
