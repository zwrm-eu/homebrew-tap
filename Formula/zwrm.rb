class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.8/zwrm-darwin-arm64"
      sha256 "7bc21a9e1ef29a13deea19b158489d667c034cb255061a48c91d9e83155fe31b"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.8/zwrm-darwin-amd64"
      sha256 "a0e7913c3994cf70ab0a8132e78f2ca7c31a8822fb57f1681f900401b8986870"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.8/zwrm-linux-arm64"
      sha256 "d606c1fe6d20dba135b77c8f929f531ec3082a7b7ff81f06a3bdb10260304b4b"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.8/zwrm-linux-amd64"
      sha256 "0a47ef88218c3e1c72c9cc82090ea6d10341355bc21188d4a8ce6cc5298b34d1"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
