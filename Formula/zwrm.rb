class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.12/zwrm-darwin-arm64"
      sha256 "af88495bf59ed2c8455f79a22443a040af1dab97ce1b22800d8bd765cf0837fb"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.12/zwrm-darwin-amd64"
      sha256 "03095bb6de0d1c188d5c313d0c6c5c01da355aa24c45a0de6da952a802cabd23"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.12/zwrm-linux-arm64"
      sha256 "cf44a72d48708df78976e5758b2865e9ed4ac9bd786e4646f37ddc1a4f2ce35e"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.12/zwrm-linux-amd64"
      sha256 "d18817da5047c5597a5038a3ed8d340f033e7a68a30773fd3487bf90b5f25b04"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
