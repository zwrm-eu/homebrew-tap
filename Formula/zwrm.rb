class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.40"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.40/zwrm-darwin-arm64"
      sha256 "882eb8f87317c2ed8e7d9168c02597c7db56018e9f88feb3ca9a328657ae598e"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.40/zwrm-darwin-amd64"
      sha256 "7e966e793efeeb8172f0da4b71cfdf630e721a023369b43b28fdb58cfc12bc23"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.40/zwrm-linux-arm64"
      sha256 "a272c32faf56260b346423ecf3f6da95c1f84c9ccdb4590d595f48deb167110a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.40/zwrm-linux-amd64"
      sha256 "2e460b19a7161961f263244fb0e0be3aee3f992c3a34bb37e6a88940f165bc05"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
