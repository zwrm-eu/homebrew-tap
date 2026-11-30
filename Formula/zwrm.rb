class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.31/zwrm-darwin-arm64"
      sha256 "0a984ee9401874f5fc072ef4286267a8b3495c7a15a56003aad2194c3f08716f"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.31/zwrm-darwin-amd64"
      sha256 "534ae1fa0d838fb12de7257d50d4820a5821532b52a0bd7a05691e2d82441491"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.31/zwrm-linux-arm64"
      sha256 "2384bf721cf79bb64c0b3836cf718439b217641dd49d4a28122404e3b9255b8a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.31/zwrm-linux-amd64"
      sha256 "25ca4bb7e7027f2fd3bb6d4283bd7af461038ec7f38ab757da34edf8865b13b8"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
