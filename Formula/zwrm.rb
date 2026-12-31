class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.7/zwrm-darwin-arm64"
      sha256 "d5cfa66f1eee687faaf726161e0395aa4d77bedfd08212c2a00aa61c4fcc08c5"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.7/zwrm-darwin-amd64"
      sha256 "e1c20be68cd47835d165be209cf6320234af9fa306f4e7454d530ea29d8e79d2"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.7/zwrm-linux-arm64"
      sha256 "be9092a432c492270a5fb6118067f3d2e6ee69ba4dd397262e114a939327a8b4"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.7/zwrm-linux-amd64"
      sha256 "d59c11937e469848eeefd87c53e9ae7b86a145539b2441ef18618d811fac9c5a"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
