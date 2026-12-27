class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.12/zwrm-darwin-arm64"
      sha256 "46bff5d16aa667cf54de1742b9d11f94b913ea340c237851411d5d846771d826"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.12/zwrm-darwin-amd64"
      sha256 "dbb97b3d141c9835406745fcde576d771591635992dd53c4a9ea610aaa98d33e"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.12/zwrm-linux-arm64"
      sha256 "eb1f85178a8f697c7c91fddcb88f5b8f02fd89745b8bdfc08d1861b8fe6c1ba4"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.12/zwrm-linux-amd64"
      sha256 "dee2e602eb365b28786f49c515c17165eabfa7a0dd79b4a075b83594d17a6a24"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
