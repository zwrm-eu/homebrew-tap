class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.18/zwrm-darwin-arm64"
      sha256 "767954aeaea247d7952de4ef6ec26d02c77db6a58077742b374a4da0ecfd3207"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.18/zwrm-darwin-amd64"
      sha256 "d7ce8d10a27e0f3dcd10624f20bae026ae6f6e11a92c1e94a860b9cdf3021f09"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.18/zwrm-linux-arm64"
      sha256 "d5b1283bd924f45f5a6a19f95e250a6865ba5220f7c4f3ad9bc06eae8f7de919"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.18/zwrm-linux-amd64"
      sha256 "f0de87e1234b8ebbf380fe64dd4212a1c0ad3c29589bb1fe76b097b0a60bf41d"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
