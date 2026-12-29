class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.22/zwrm-darwin-arm64"
      sha256 "3368b92e3398e1efb1bb1ef697d6ae7ccba34684a17d83dfe07f375621cd721c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.22/zwrm-darwin-amd64"
      sha256 "49ffab6011aafba919757f42879ec68127db4dc41fcf2ee1a0dad669803b9c4b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.22/zwrm-linux-arm64"
      sha256 "e12ee963f316b7f571be170ed0dcf886d3c146db9c527c6f9c4d98368b5b1cf6"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.22/zwrm-linux-amd64"
      sha256 "db6f55182aa34ee1b0612aff04b00bf198e963f483021edfb20cc25919f6d979"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
