class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.26/zwrm-darwin-arm64"
      sha256 "a5c2f9be1f990606fa09e7fa7ee250758a43f242cb6338a68806a2fb33277e50"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.26/zwrm-darwin-amd64"
      sha256 "8aed449256bd7d02bff6d7bf7745ce6c08758f26145127edff8c89233082885e"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.26/zwrm-linux-arm64"
      sha256 "130cd951c0b12dff7bf47e9fb11efa4d847f504c1a76f95acab8b61b459fb7ad"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.26/zwrm-linux-amd64"
      sha256 "08fb61d2b594c4283c7d7882998b537c4d95e6845ce444bd2d91e392777de2fd"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
