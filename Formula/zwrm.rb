class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.37/zwrm-darwin-arm64"
      sha256 "650e7126b0cb8b753c340ba62a4e6651798f06e4b6910777dc4e8546e01ccff1"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.37/zwrm-darwin-amd64"
      sha256 "21131b1369d7ed6762e02efbd52e7b65961dc5be7f8526101891603e2b98d8d4"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.37/zwrm-linux-arm64"
      sha256 "473eb1137adbac33f9716613f0b8f81677128fc9d2fdeea7c38e8b259b487b52"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.37/zwrm-linux-amd64"
      sha256 "d24b81ee86b186b79ca76fa6c92dac536928b1e904d7b50623eff19dd7d18686"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
