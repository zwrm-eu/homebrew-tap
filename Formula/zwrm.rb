class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.44"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.44/zwrm-darwin-arm64"
      sha256 "548f33490d7e3d9073d0b8006c0a788d9daacdd50fa28c2b134b82dffc802a5d"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.44/zwrm-darwin-amd64"
      sha256 "57ad3b3add839ee33f8679e8538b7eb2bcd3eece480def78c26fad0aa4ea130e"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.44/zwrm-linux-arm64"
      sha256 "b77563b28c8c118047db376142a73229d04874bcbb2bea41096557a9b1c8f7c1"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.44/zwrm-linux-amd64"
      sha256 "90100309e74411743066c86622dd9daabec78fca03bbfa40957bb2db16bbc848"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
