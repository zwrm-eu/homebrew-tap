class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.12/zwrm-darwin-arm64"
      sha256 "b089b8199667a0aacd572563ed685867434bade6b4696cdd71e1703a40c8d3c1"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.12/zwrm-darwin-amd64"
      sha256 "5f978db366d3e9e4f7828a97342a28876a55727834848ffa4a5dd4b0eb76fa5a"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.12/zwrm-linux-arm64"
      sha256 "2f2bd1b3aefd38eab425233ae1598483ebedecd0c7086ef92a6e6902040d7276"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.12/zwrm-linux-amd64"
      sha256 "3fab8436df0c119b8485faf371fb2d9da56e8bcf5a3ffa60564198e0a6a44ecf"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
