class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.21/zwrm-darwin-arm64"
      sha256 "138163186c763f35fc0d1f2107daf715c7074dc724f05df637fe63e62c79c010"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.21/zwrm-darwin-amd64"
      sha256 "9684f3e2723756317dacf75dace7762ae7df793b91f8b8d6c2a3fbe9c2fddb0c"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.21/zwrm-linux-arm64"
      sha256 "71b7bc2544748ede56d1642c4183750d6151e4b98840d55c05f5c44e07ef3b7d"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.21/zwrm-linux-amd64"
      sha256 "7e4c294dd904b82b520c8de5c0214a07b8f54c963c7f5831f9eb2e8835bfac0b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
