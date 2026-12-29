class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.23/zwrm-darwin-arm64"
      sha256 "a3619749cc41c9e3922a7cd63123ffee284880889c17b5c0ed328df3cb030972"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.23/zwrm-darwin-amd64"
      sha256 "74a8dfa757aadd0d880dd3d8c45f5deafb79646b5fc004fb59332e9f5815deaa"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.23/zwrm-linux-arm64"
      sha256 "1782b474e58d98e974b555c3542c5366cc9c0a80eaa50ce6cce9a3c83cd8d2f3"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.23/zwrm-linux-amd64"
      sha256 "2fc6d40f7cfa673621b2214c9a72bd441eb3604cfd32acfbf5314eb247327c87"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
