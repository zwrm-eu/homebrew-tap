class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.9/zwrm-darwin-arm64"
      sha256 "456b1767eeca54f08521c1d3eb1c8e6402bbd7d58db51d847861716957f82ad1"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.9/zwrm-darwin-amd64"
      sha256 "0e0beaaecec9c7ed1238595902c01c8d6902821b351a356c5d04704e3c32d537"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.9/zwrm-linux-arm64"
      sha256 "b55ca0d71a614f4ca371c43513b2973c0b8d9be674d53d4a416bf0c1a61e4bbe"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.9/zwrm-linux-amd64"
      sha256 "3df45212ff23568dd3c5c9bc0609b186694c788ce09e48df5d38b4b622efaca8"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
