class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.1/zwrm-darwin-arm64"
      sha256 "e2bc3d20202329f9357c8e46cd3982219433d8780741e518e67a34ee58b819d6"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.1/zwrm-darwin-amd64"
      sha256 "222b620876abe9120d6d877ef516bf2c471d489c3fc4c2ae1f8f14bafa6bdf92"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.1/zwrm-linux-arm64"
      sha256 "cec5c90fb74427f014d32240018d5383b0403e174c4e0f9a5982d1d34c4d73ed"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.1/zwrm-linux-amd64"
      sha256 "cad2bcc4ef3b4f114c98951b5237d090772ca61b12ddda22400254c4ca93a8e5"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
