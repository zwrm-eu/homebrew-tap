class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.10/zwrm-darwin-arm64"
      sha256 "e028757af6f2138575822a120d8164fb8390af8f8e092ac8d72de4cb9db9fc2f"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.10/zwrm-darwin-amd64"
      sha256 "8bb8d65fd4a6fe9a35a458037cf35b93c697d22f04c8966260d717408ce1c540"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.10/zwrm-linux-arm64"
      sha256 "489844e4def95cfaebcc2ea789272fa68c8382184d52cba133435fefbb259177"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.10/zwrm-linux-amd64"
      sha256 "193989117be120872aba7afb1873bf2122f0e52a6e80867102f09c25e66488a9"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
