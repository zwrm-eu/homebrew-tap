class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.30/zwrm-darwin-arm64"
      sha256 "bcf7ebc4d553e9f50578f0fef9e278d9191e59dd96e062518e83592539f61f39"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.30/zwrm-darwin-amd64"
      sha256 "82f8166a17a2cf63d78091b324a0ee51c9e225b39de36e383e601b104bf3e1fe"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.30/zwrm-linux-arm64"
      sha256 "7579fa923220e0c5804cfc21de9159393a75770e6efec9c6a43bc8c240a4da89"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.30/zwrm-linux-amd64"
      sha256 "3f894b72fb3e5e76c65ed926dbe1618976c429cc795126c111c2b8ebf5532e6f"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
