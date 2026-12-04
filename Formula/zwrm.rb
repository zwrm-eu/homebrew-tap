class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.4/zwrm-darwin-arm64"
      sha256 "f3f916152b41e98340b89e0819182af4ac86af6cdab45f05041861690d545be9"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.4/zwrm-darwin-amd64"
      sha256 "daca80486646c09c509a2216c2de6ee0878b4f42655f00e9f1ae53dbf02d7f6d"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.4/zwrm-linux-arm64"
      sha256 "3c73c70ea0bdb7593a81c388c8ffe7cb7c84619a147637cac1b6f7cf0431e138"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.4/zwrm-linux-amd64"
      sha256 "4c360d75da1ced0fd33d8da45b84c75adf743e8366c5604770b999bceff82289"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
