class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.34/zwrm-darwin-arm64"
      sha256 "0d1cf671134f1760e35b80c8baf91a1a70ce91c81c8922ff854e7b46c272a01b"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.34/zwrm-darwin-amd64"
      sha256 "a5ec831a5bad1127dd2c46e4adbfdfdcb5e9549a54e76e3ef25b1fe36b28e9f4"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.34/zwrm-linux-arm64"
      sha256 "d13c201d76d37b7035fd0d422436aa745c7379eee7ffce598e545f682659405c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.34/zwrm-linux-amd64"
      sha256 "ef31ba56de93dfcf96de0f4c9e84ccc7de70b657dad464993ad4774a116b57d5"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
