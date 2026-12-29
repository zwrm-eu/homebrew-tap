class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.24/zwrm-darwin-arm64"
      sha256 "a9fcb2ca88bd66a8b56a64fb2accf88570ada3fd7c478bb8c06b124dd774b20a"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.24/zwrm-darwin-amd64"
      sha256 "f286d33f61d72df5b8fa4c8ec201ccabdbf92e8ea09d2c6f2d899e85829144ac"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.24/zwrm-linux-arm64"
      sha256 "707c5b2471a1971917cac2320034fa4b6db4bea844a3c1e03a2150c4b24c0cd6"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.24/zwrm-linux-amd64"
      sha256 "d20616ae5add3d0a88749976dde646a0ecd077b69865ca5b381ff458a08b5ab5"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
