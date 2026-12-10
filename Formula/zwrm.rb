class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.27/zwrm-darwin-arm64"
      sha256 "85158a3ee306631985f44ddc174263285e03aaefcc4f6173d34781744ea52cc9"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.27/zwrm-darwin-amd64"
      sha256 "fcb1595ee103beb29665d4cf19d9504fc768efaa8bfb1272df63905e9fcf7b77"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.27/zwrm-linux-arm64"
      sha256 "156e0f431321c54ba7c47198d7c2c63e6cff0a86cde8589ee0c0b4139c6630b7"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.27/zwrm-linux-amd64"
      sha256 "76df00e0a5d321b4a438ccb5c8c2fe60d779bd9f2bb43b45f9213c756072b242"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
