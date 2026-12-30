class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.34/zwrm-darwin-arm64"
      sha256 "242d7425fac40569a984eedbbef618d86006b8ec2a76e2c6d79537f2598511e2"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.34/zwrm-darwin-amd64"
      sha256 "b7c7b2e4200b11aead3f08993d62d3cef4d0d06e57059851ba1ff0ebbd11c71f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.34/zwrm-linux-arm64"
      sha256 "593094cfaef93d4fe75777779366f4a00b75f4db66dcf7b186d4d4284dd5a4b4"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.34/zwrm-linux-amd64"
      sha256 "dfc68b33d24c645894126c6e23afda03c698066a3e1770825790ec4e14c88458"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
