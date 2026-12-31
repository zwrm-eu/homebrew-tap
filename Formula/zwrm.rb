class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.5/zwrm-darwin-arm64"
      sha256 "206823613a1ed7a013e050dab82f00ff5ffb3fcca50c6ac241813bc70531ddb4"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.5/zwrm-darwin-amd64"
      sha256 "309a9ab612a73e72d7f8088e144d55cc094d710f13ade7407f78924b63b0b321"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.5/zwrm-linux-arm64"
      sha256 "9fd8c45772bd8450e9fa34b0fabdf4a67aef163b6553b9806cbc3881f77d801f"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.5/zwrm-linux-amd64"
      sha256 "850907dfe5b59daa9793aba94d9f08ccb428f57fc5e32a7727ad5ba459394ad2"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
