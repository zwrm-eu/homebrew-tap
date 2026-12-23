class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.1/zwrm-darwin-arm64"
      sha256 "e55f057292dff51dcf4c97cd61ed67b41da1c0a0a0041ab9ba4b2b9689c93d82"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.1/zwrm-darwin-amd64"
      sha256 "318216c86cf8aa9c29340cf07f1522a13a710bd3776415ada9b97d68749d4e48"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.1/zwrm-linux-arm64"
      sha256 "23d828b7fa25cb16e14342243f7ccb90341155bc63be99a59a1090e54998cb01"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.1/zwrm-linux-amd64"
      sha256 "2ac1bea2af4f25fcda361d105d5a7ec5db7ae3d4c95ac2234928cc56846b6130"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
