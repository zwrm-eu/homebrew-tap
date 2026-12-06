class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.16/zwrm-darwin-arm64"
      sha256 "83affdb59b6e851de94b000f2aebfd4784b2442a6ef3801880196dbf080d40fc"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.16/zwrm-darwin-amd64"
      sha256 "751044d832a07076ffd7e61d5782d3b195ebfeb0b66b2ec8e89beb9150bf0270"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.16/zwrm-linux-arm64"
      sha256 "bc3c3b47bc7a5739f838fe54bf1c684ce4ff351c4bd7be2ce30073e3be53b81b"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.16/zwrm-linux-amd64"
      sha256 "d15f4f6e37e2414df6eecaa5f0eb237b43ae602963cdea28ba4dedcc9ba3ac0b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
