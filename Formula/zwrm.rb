class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.28/zwrm-darwin-arm64"
      sha256 "a4e82d63547536fe66d91651de8772a4c9e6505efddb079d82865252221923ab"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.28/zwrm-darwin-amd64"
      sha256 "751f573bfd5f7daee4f8bc941de6885345b6cd6a2363a1a63a9fe07aaba95a84"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.28/zwrm-linux-arm64"
      sha256 "3e0544ec152dbaff2279f526d2bb8829279c8ddb0c648965b5550b070643fd98"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.28/zwrm-linux-amd64"
      sha256 "35e40e6f2a2b2a7787e5349569c9224161c3438f8ce926da93d975bf2f7ed3a0"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
