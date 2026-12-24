class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.3/zwrm-darwin-arm64"
      sha256 "40d00a5772b9cd7d81c2509b93cd91b91117e8cb7a3e8ed1f7bfe38142bb49d7"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.3/zwrm-darwin-amd64"
      sha256 "3521e1fee6612d999e282884f25acc9e02da7d04e1256dfb310a3c82532bcb8b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.3/zwrm-linux-arm64"
      sha256 "ff26dcde5f1586090b56309a52786a4db7e1813909fe0826b01aea265509f463"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.3/zwrm-linux-amd64"
      sha256 "68ca80f78d6634e392b0597b9db4f321a70b5a82fd541b3dba554e09233e6c9a"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
