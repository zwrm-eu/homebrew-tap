class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.19/zwrm-darwin-arm64"
      sha256 "e83528335e4fb5ba6ea4343f0872efe3fcdc85bdbec1d681b8990c9e192029f5"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.19/zwrm-darwin-amd64"
      sha256 "f8c0ab4a5403acb39442d595a80a37d420d72fed4ef9743a898a0d336520196b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.19/zwrm-linux-arm64"
      sha256 "ed7f422901b04505863e415298e205b72d0c9d15a4a9cc23dee3308d374aef9f"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.19/zwrm-linux-amd64"
      sha256 "06b4be1a306840fbe1afafc7ea9e6175e3cc8d61e2b3595d6bf8f73ed7c0427d"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
