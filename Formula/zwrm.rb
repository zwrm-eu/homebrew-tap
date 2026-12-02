class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.4/zwrm-darwin-arm64"
      sha256 "ca3f087d102bb337eafff257645e4fee9b5eb24e10f06566b0b6e9b356ca398c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.4/zwrm-darwin-amd64"
      sha256 "eba1ec513dce4a6025878b355921ae99f219630cdd8f9344df4bac4dbfbba23c"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.4/zwrm-linux-arm64"
      sha256 "8171125427cb754b4b8b4dbba4466694d66ddaa4b5a0f8adb22cb5d5736fcdf9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.4/zwrm-linux-amd64"
      sha256 "e1d4ba8c8a6cc31b839d4f039b8b6448b88d682a54cbfca34646cde1a3e12aa3"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
