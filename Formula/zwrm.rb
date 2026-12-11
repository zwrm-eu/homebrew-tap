class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.32/zwrm-darwin-arm64"
      sha256 "66bcd2ec8a45c6b7a70af2ea09b3eaca30b9aa57f3edaa2d405f578230657093"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.32/zwrm-darwin-amd64"
      sha256 "48c6492fa326906994dcf3eac439a9a1ae8b261b3396fa2b9e426d448823ee38"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.32/zwrm-linux-arm64"
      sha256 "568237d923f7191a6febd93225f956a6b08cc5c2349078afdca750798d53b871"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.32/zwrm-linux-amd64"
      sha256 "a28997f312afe2bbc4c8b2950af4adf23c84995097841e53353c108d68ed422e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
