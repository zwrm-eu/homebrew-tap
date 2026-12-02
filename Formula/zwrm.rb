class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.0/zwrm-darwin-arm64"
      sha256 "e4484dbb13a57c135bb96555bd09582cfb5eb95e813a1138650d831c68d115cc"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.0/zwrm-darwin-amd64"
      sha256 "f1ea15e852d6143f38afd1e27fe9461c2a0122ae0b8e44dd072e6095e1fcb380"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.0/zwrm-linux-arm64"
      sha256 "9fc89424f58b860be45105770fc411a5cd86c6be9cc410f4bf6ab4779bb74063"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.0/zwrm-linux-amd64"
      sha256 "20df24898eee09c8ab37da980f745d5711bed3a61eecb34da4be833d41b70fbc"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
