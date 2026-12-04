class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.2/zwrm-darwin-arm64"
      sha256 "2ea5addb9bce0ea6b723a30194e3fcb6911f6d29772905a2f93aaf7243f919f4"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.2/zwrm-darwin-amd64"
      sha256 "9141eadc425a17c6e607244809321dbaf0c7c8a0085e5ea68cffc7f0c68042b8"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.2/zwrm-linux-arm64"
      sha256 "15f019177338063b24425c5b4528c83d46e22cc65407561ee84c910f55e804bb"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.2/zwrm-linux-amd64"
      sha256 "cd033921c127e5e85c7467c07416a7ff3d85c09dfa6586c809ec05ed7a4c2bb8"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
