class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.22/zwrm-darwin-arm64"
      sha256 "b2a3d00a7f957694ccd59c19c346f15ac0bd226a30555ba697c8302ca050021f"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.22/zwrm-darwin-amd64"
      sha256 "037425eadfb5bffe52f65f978ce603d23cd9691c6384fc510f74f020842ad655"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.22/zwrm-linux-arm64"
      sha256 "505e0b34ed096bf38c4d03fbb2c44b895b7a9739ce1dfba3ee8dbfd66b1dcaf4"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.22/zwrm-linux-amd64"
      sha256 "205913a800579980eef70a10436b35a583451b139c1497b15183c920d21f9446"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
