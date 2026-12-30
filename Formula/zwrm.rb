class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.35/zwrm-darwin-arm64"
      sha256 "23594ab2f81424bb8fc88c330a0e27994179d52225128dcd079d27107f5b13cf"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.35/zwrm-darwin-amd64"
      sha256 "6bb177eb10c17d68bc29c0a1b781e2f2e7dff8b028a9442d12e7f7762c99afc0"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.35/zwrm-linux-arm64"
      sha256 "e250f0169b28fea33ba63e5351328b42f325ba238680b0c9859a1bb9969fe046"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.35/zwrm-linux-amd64"
      sha256 "919f02e86a002b864148a81aad8bc5b289b163f34f2d9243162932efd1d8a182"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
