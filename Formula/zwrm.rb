class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.11/zwrm-darwin-arm64"
      sha256 "f96eedfcd56977ac74c5b080f03f3ae0e57f80d3928f5763de7dd362009206f0"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.11/zwrm-darwin-amd64"
      sha256 "e5480a0458cac3f0b209ceebb0a25ef8915d44b65f4317f0c8c1dc2500fe0937"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.11/zwrm-linux-arm64"
      sha256 "132451a8af8171a080f5529f83b3370e07cc00567df64b59b56425e6d434c2da"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.11/zwrm-linux-amd64"
      sha256 "282e2a4d561d05068f464a56e67ef8eea3469d89c806342e794df0b021771d9d"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
