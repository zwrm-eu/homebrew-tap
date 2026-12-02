class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.3/zwrm-darwin-arm64"
      sha256 "04826a5763e3c5ce72682f7d8de4b18cbb5e64486786133b786463bec816542b"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.3/zwrm-darwin-amd64"
      sha256 "145de24500627e05f4072a2e6ad3e35f8442c0573caeab3951d4b0302be2ea9c"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.3/zwrm-linux-arm64"
      sha256 "9e8fd3bb26097431ecdcca75a2ac7422b1816ef37ae086c35b93ad14260de5e5"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.3/zwrm-linux-amd64"
      sha256 "5adad4a5d083bc757421f5315427263ccd83f7bcb313edf35b538c5fe3a3236f"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
