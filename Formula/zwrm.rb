class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.15/zwrm-darwin-arm64"
      sha256 "f451e955089829feec1eab36d942c38f775211f80b1a96da6915f81b3488cf73"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.15/zwrm-darwin-amd64"
      sha256 "566cfdcdf42eb9ad4164757d257d50d5790bdc512593f9aed95bc0bae2f7d1c0"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.15/zwrm-linux-arm64"
      sha256 "32a68d499f69853e919352dfe1930bd9b24b789ee87e326d8888105e774122c8"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.15/zwrm-linux-amd64"
      sha256 "04ec39987470c2e81e3f785fddc1ded79d7cceef4f4c164a4e27d06956573b33"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
