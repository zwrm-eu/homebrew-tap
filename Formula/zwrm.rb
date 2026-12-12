class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.0/zwrm-darwin-arm64"
      sha256 "0bbe17fa5b3578c513bce5350e4f435f3083283792b5772a8edbddd7a17bbb20"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.0/zwrm-darwin-amd64"
      sha256 "11a26c47062089b8dda21d450604ebdb9196eeca955d953916814985c7c15dfe"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.0/zwrm-linux-arm64"
      sha256 "c5ea1c473c495a608c0b99527ccbe2901e7da17579dc5e7e31df51965ba07d7a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.0/zwrm-linux-amd64"
      sha256 "076ebc1e8b6da500735bcbffe342a081827328022e88f505a6dc061e7f26115e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
