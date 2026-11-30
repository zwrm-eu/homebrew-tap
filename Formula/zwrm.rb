class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.35/zwrm-darwin-arm64"
      sha256 "903aac8b1fa2e6fd13dc4587fe109cc6b5b524276801cca17762e969ee389e7c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.35/zwrm-darwin-amd64"
      sha256 "71965fb65a9e31021e44b6efb4f208f46ce92428bf9e1a20437c4d03be7a52e9"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.35/zwrm-linux-arm64"
      sha256 "861a24b2becc77443d24c0b1b1e25f4365dbb415d5e47a44c1461e9f3360b919"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.35/zwrm-linux-amd64"
      sha256 "33890594257125375a4464e00dfb8a4fd7669fd7a21211f4a8eea573de44930e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
